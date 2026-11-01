param(
    [Parameter(Mandatory=$true)][ValidateNotNullOrEmpty()][string]$FeatureDirectory,
    [ValidateSet('Context','Check','Template','Prerequisites')][string]$Action = 'Context',
    [ValidateSet('specify','clarify','plan','tasks','analyze','implement','checklist','converge','taskstoissues')][string]$Stage,
    [ValidatePattern('^[a-z0-9-]+$')][string]$TemplateName = 'spec-template',
    [string]$PythonExecutable
)

# Project-owned helper adapter, not a skill executor or an approval gate.
# Every child inherits the explicit feature and no-persist scope; no caller may
# rely on this temporary environment surviving a later, independent helper call.
$ErrorActionPreference = 'Stop'
if (($Action -eq 'Prerequisites') -ne [bool]$Stage) { throw 'Use -Action Prerequisites together with -Stage' }
if ($Action -ne 'Template' -and $PSBoundParameters.ContainsKey('TemplateName')) {
    throw 'TemplateName is only supported with -Action Template'
}
$root = (Resolve-Path -LiteralPath (Split-Path -Parent $PSScriptRoot)).Path
if ((Get-Location).Path -ne $root) { throw 'Run tools/spec-kit.ps1 from the verified Host root' }
$featurePath = if ([IO.Path]::IsPathRooted($FeatureDirectory)) { $FeatureDirectory } else { Join-Path $root $FeatureDirectory }
$feature = [IO.Path]::GetFullPath($featurePath).TrimEnd([IO.Path]::DirectorySeparatorChar, [IO.Path]::AltDirectorySeparatorChar)
$specs = (Join-Path $root 'specs') + [IO.Path]::DirectorySeparatorChar
if (-not $feature.StartsWith($specs, [StringComparison]::OrdinalIgnoreCase) -or
    -not (Test-Path -LiteralPath $feature -PathType Container) -or
    -not (Test-Path -LiteralPath (Join-Path $feature 'spec.md') -PathType Leaf)) {
    throw 'FeatureDirectory must identify an existing Host feature under specs/'
}
# Lexical containment alone does not constrain junctions/symlinks. Reject them
# along the feature path and its direct document inputs rather than following.
$entry = $feature
while ($entry -ne $root) {
    if ((Get-Item -LiteralPath $entry -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) {
        throw 'FeatureDirectory must not traverse a reparse point'
    }
    $entry = Split-Path -Parent $entry
}
foreach ($name in @('spec.md','plan.md','tasks.md')) {
    $document = Join-Path $feature $name
    if ((Test-Path -LiteralPath $document) -and
        ((Get-Item -LiteralPath $document -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw 'Feature documents must not be reparse points'
    }
}
if ($env:SPECIFY_INIT_DIR -and (Resolve-Path -LiteralPath $env:SPECIFY_INIT_DIR).Path.TrimEnd([IO.Path]::DirectorySeparatorChar, [IO.Path]::AltDirectorySeparatorChar) -ne $root) {
    throw 'Conflicting SPECIFY_INIT_DIR; inspect the caller context before proceeding'
}
if ($env:SPECIFY_FEATURE_DIRECTORY) {
    $existing = $env:SPECIFY_FEATURE_DIRECTORY
    if (-not [IO.Path]::IsPathRooted($existing)) { $existing = Join-Path $root $existing }
    if ([IO.Path]::GetFullPath($existing).TrimEnd([IO.Path]::DirectorySeparatorChar, [IO.Path]::AltDirectorySeparatorChar) -ne $feature) {
        throw 'Conflicting SPECIFY_FEATURE_DIRECTORY'
    }
}
if ($env:SPECIFY_FEATURE -and $env:SPECIFY_FEATURE -ne (Split-Path $feature -Leaf)) {
    throw 'Conflicting SPECIFY_FEATURE label'
}
$variables = @('SPECIFY_INIT_DIR','SPECIFY_FEATURE_DIRECTORY','SPECIFY_FEATURE_NO_PERSIST',
    'SPECKIT_PYTHON_EXECUTABLE','PYTHONDONTWRITEBYTECODE','TEMP','TMP')
$saved = @{}
foreach ($name in $variables) { $saved[$name] = [Environment]::GetEnvironmentVariable($name, 'Process') }
try {
    $env:PYTHONDONTWRITEBYTECODE = '1'
    $candidate = if ($PythonExecutable) { $PythonExecutable }
        elseif ($env:SPECKIT_PYTHON_EXECUTABLE) { $env:SPECKIT_PYTHON_EXECUTABLE }
        elseif ($env:SPECKIT_PYTHON) { $env:SPECKIT_PYTHON }
        else { 'python' }
    $python = Get-Command $candidate -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $python) { throw 'Python interpreter not found; select an existing Python 3 with PyYAML' }
    if ($python.Source -match '[\\/]Microsoft[\\/]WindowsApps[\\/]') { throw 'Python resolves to an app execution alias; select an installed interpreter' }
    & $python.Source -B -c 'import sys,yaml; assert sys.version_info.major == 3' *> $null
    if ($LASTEXITCODE -ne 0) { throw 'An existing Python 3 with PyYAML is required; no installation is performed' }
    $env:SPECKIT_PYTHON_EXECUTABLE = $python.Source
    $env:SPECIFY_INIT_DIR = $root
    $env:SPECIFY_FEATURE_DIRECTORY = $feature
    $env:SPECIFY_FEATURE_NO_PERSIST = '1'
    $core = Join-Path $root '.specify/scripts/powershell'
    $shell = (Get-Process -Id $PID).Path
    $helper = 'check-prerequisites.ps1'
    $helperArgs = @('-Json')
    switch ($Action) {
        'Context' { $helperArgs += '-PathsOnly' }
        'Check' { $helperArgs += @('-RequireSpec','-RequireTasks','-IncludeTasks') }
        'Template' { $helper = 'resolve-template.ps1'; $helperArgs = @($TemplateName,'-Json') }
        'Prerequisites' {
            $Stage = $Stage.ToLowerInvariant()
            # Do not require an output before the stage that creates it. Later
            # stages retain the official plan/tasks hook, never PathsOnly.
            switch ($Stage) {
                { $_ -in @('specify','clarify','plan') } { $helperArgs += '-PathsOnly' }
                'tasks' { $helperArgs += '-RequireSpec' }
                'checklist' { $helperArgs += @('-Template','checklist-template') }
                default { $helperArgs += @('-RequireSpec','-RequireTasks','-IncludeTasks') }
            }
            $required = @()
            if ($Stage -ne 'specify') { $required += 'spec.md' }
            if ($Stage -in @('tasks','checklist','analyze','implement','converge','taskstoissues')) { $required += 'plan.md' }
            if ($Stage -in @('analyze','implement','converge','taskstoissues')) { $required += 'tasks.md' }
            foreach ($name in $required) {
                if (-not (Test-Path -LiteralPath (Join-Path $feature $name) -PathType Leaf) -or
                    [string]::IsNullOrWhiteSpace([IO.File]::ReadAllText((Join-Path $feature $name)))) {
                    throw "Stage $Stage requires nonempty $name; no prerequisite stage is run automatically"
                }
            }
        }
    }
    # Only template composition can need temporary files. Analyze and other
    # non-template prerequisite calls create no diagnostic directory/artifact.
    if ($Action -eq 'Template' -or ($Action -eq 'Prerequisites' -and $Stage -eq 'checklist')) {
        $temp = Join-Path $root '.data/logs/spec-kit/tmp'
        New-Item -ItemType Directory -Path $temp -Force | Out-Null
        $env:TEMP = $temp
        $env:TMP = $temp
    }
    $output = & $shell -NoProfile -File (Join-Path $core $helper) @helperArgs
    if ($LASTEXITCODE -ne 0) { throw "Spec Kit $Action failed with exit code $LASTEXITCODE" }
    if ($Action -eq 'Prerequisites') {
        $result = $output | ConvertFrom-Json
        if ($result.FEATURE_DIR -ne $feature) { throw 'Prerequisite helper returned a conflicting feature' }
        $result | Add-Member -NotePropertyName STAGE -NotePropertyValue $Stage
        $result | Add-Member -NotePropertyName SKILL -NotePropertyValue "speckit-$Stage"
        $result | Add-Member -NotePropertyName STAGE_EXECUTED -NotePropertyValue $false
        $result | Add-Member -NotePropertyName VALIDATION -NotePropertyValue 'structural prerequisites only; authorization, quality and lifecycle gates still require agent review'
        $result | ConvertTo-Json -Depth 5 -Compress
    } else {
        $output
    }
} finally {
    foreach ($name in $variables) { [Environment]::SetEnvironmentVariable($name, $saved[$name], 'Process') }
}
