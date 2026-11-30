# Focused synthetic/tooling checks; no Host/native/browser or product tests.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if ((Get-Location).Path -ne $root) { throw 'Run from the Host root' }
$runner = Join-Path $PSScriptRoot 'spec-kit.ps1'
$feature = 'specs/003-m6-client-integration'
$names = @('SPECIFY_INIT_DIR','SPECIFY_FEATURE_DIRECTORY','SPECIFY_FEATURE','SPECIFY_FEATURE_NO_PERSIST',
    'SPECKIT_PYTHON_EXECUTABLE','SPECKIT_PYTHON','PYTHONDONTWRITEBYTECODE','TEMP','TMP')
$initial = @{}
foreach ($name in $names) { $initial[$name] = [Environment]::GetEnvironmentVariable($name,'Process') }
$locator = Join-Path $root '.specify/feature.json'
$hash = (Get-FileHash -LiteralPath $locator).Hash
$count = 0
function Assert-True($condition, $label) {
    if (-not $condition) { throw "FAILED: $label" }
    $script:count++
}
function Assert-Fails([scriptblock]$operation, [string]$pattern) {
    $caught = $null
    try { & $operation | Out-Null } catch { $caught = $_.ToString() }
    Assert-True ($caught -and $caught -match $pattern) "expected rejection: $pattern"
}
function Get-TreeFingerprint([string[]]$paths) {
    (@(foreach ($path in $paths) {
        Get-ChildItem -LiteralPath $path -Recurse -Force | Sort-Object FullName | ForEach-Object {
            if ($_.PSIsContainer) { $_.FullName + ':directory' }
            else { $_.FullName + ':' + (Get-FileHash -LiteralPath $_.FullName).Hash }
        }
    }) -join "`n")
}
$protected = @('.dsh/skills','.specify/scripts','.specify/templates','.specify/presets') | ForEach-Object { Join-Path $root $_ }
$protectedHash = Get-TreeFingerprint $protected
try {
    foreach ($name in @('SPECIFY_INIT_DIR','SPECIFY_FEATURE_DIRECTORY','SPECIFY_FEATURE','SPECKIT_PYTHON_EXECUTABLE','SPECKIT_PYTHON')) {
        [Environment]::SetEnvironmentVariable($name,$null,'Process')
    }
    $context = (& $runner -FeatureDirectory $feature -Action Context | ConvertFrom-Json)
    Assert-True ($context.REPO_ROOT -eq $root) 'new Host root'
    Assert-True ($context.FEATURE_DIR -eq (Join-Path $root $feature)) 'explicit 003 context'
    $check = (& $runner -FeatureDirectory $feature -Action Check | ConvertFrom-Json)
    Assert-True ($check.AVAILABLE_DOCS -contains 'tasks.md') '003 prerequisites'
    $template = (& $runner -FeatureDirectory $feature -Action Template | ConvertFrom-Json)
    Assert-True ($template.TEMPLATE_CONTENT -match 'User Scenarios') 'template composition with existing Python'
    Assert-True (-not $env:SPECIFY_FEATURE_DIRECTORY -and -not $env:SPECKIT_PYTHON_EXECUTABLE) 'successful call restores process overrides'
    Assert-Fails { & $runner -FeatureDirectory '../aboard-workbench/specs/001-workbench-m6-ui' } 'existing Host feature'
    Assert-Fails { & $runner -FeatureDirectory 'specs/nonexistent-feature' } 'existing Host feature'
    $env:SPECIFY_FEATURE_DIRECTORY = 'specs/002-resource-object-commit'
    Assert-Fails { & $runner -FeatureDirectory $feature } 'Conflicting SPECIFY_FEATURE_DIRECTORY'
    $env:SPECIFY_FEATURE_DIRECTORY = $null
    $env:SPECIFY_INIT_DIR = Join-Path (Split-Path $root -Parent) 'aboard-workbench'
    Assert-Fails { & $runner -FeatureDirectory $feature } 'Conflicting SPECIFY_INIT_DIR'
    $env:SPECIFY_INIT_DIR = $null
    Assert-Fails { & $runner -FeatureDirectory $feature -PythonExecutable 'missing-python-for-synthetic-check' } 'Python interpreter not found'
    Assert-True (-not $env:SPECIFY_INIT_DIR -and -not $env:SPECKIT_PYTHON_EXECUTABLE) 'failed call restores process overrides'
    Assert-Fails { & $runner -FeatureDirectory 'specs/004-m3-external-candidate-apply' -Action Check 2>$null } 'Spec Kit Check failed'
    # Every supported existing-feature stage routes independently, even when a
    # caller explicitly disables no-persist. Nothing relies on Context's env.
    $env:SPECIFY_FEATURE_NO_PERSIST = '0'
    foreach ($stage in @('specify','clarify','plan','tasks','analyze','implement','checklist','converge','taskstoissues')) {
        $result = (& $runner -FeatureDirectory $feature -Action Prerequisites -Stage $stage | ConvertFrom-Json)
        Assert-True ($result.FEATURE_DIR -eq (Join-Path $root $feature) -and $result.STAGE -eq $stage -and
            $result.SKILL -eq "speckit-$stage" -and $result.STAGE_EXECUTED -eq $false) "independent $stage routing, not skill execution"
        Assert-True ((Get-FileHash -LiteralPath $locator).Hash -eq $hash) "$stage preserves 002 locator bytes"
        Assert-True ($env:SPECIFY_FEATURE_NO_PERSIST -eq '0' -and -not $env:SPECIFY_FEATURE_DIRECTORY) "$stage restores caller environment"
        if ($stage -eq 'checklist') { Assert-True ([bool]$result.TEMPLATE_CONTENT) 'checklist preserves composed template output' }
    }
    Assert-Fails { & $runner -FeatureDirectory $feature -Action Prerequisites } 'together with -Stage'
    Assert-Fails { & $runner -FeatureDirectory $feature -Stage analyze } 'together with -Stage'
    Assert-Fails { & $runner -FeatureDirectory $feature -Action Prerequisites -Stage unknown } 'ValidateSet|validation|argument'
    Assert-Fails { & $runner -FeatureDirectory $feature -Action Prerequisites -Stage analyze -TemplateName spec-template } 'only supported'
    $env:SPECIFY_FEATURE = '002-resource-object-commit'
    Assert-Fails { & $runner -FeatureDirectory $feature -Action Prerequisites -Stage analyze } 'Conflicting SPECIFY_FEATURE label'
    $env:SPECIFY_FEATURE = $null
    Assert-Fails { & $runner -FeatureDirectory 'specs/../tools' -Action Prerequisites -Stage analyze } 'existing Host feature'

    # Isolated synthetic project uses the unchanged official helpers, never
    # creates or edits any real feature's spec/plan/tasks. Retain for diagnosis.
    $fixture = Join-Path $root ('.data/logs/spec-kit-stage-tests/' + [Guid]::NewGuid().ToString('N'))
    $fixtureTools = Join-Path $fixture 'tools'
    $fixtureCore = Join-Path $fixture '.specify/scripts/powershell'
    $fixtureTemplates = Join-Path $fixture '.specify/templates'
    $fixtureFeature = Join-Path $fixture $feature
    foreach ($directory in @($fixtureTools,$fixtureCore,$fixtureTemplates,$fixtureFeature)) {
        New-Item -ItemType Directory -Path $directory -Force | Out-Null
    }
    Copy-Item -LiteralPath $runner -Destination (Join-Path $fixtureTools 'spec-kit.ps1')
    foreach ($name in @('check-prerequisites.ps1','common.ps1','resolve-template.ps1')) {
        Copy-Item -LiteralPath (Join-Path $root ".specify/scripts/powershell/$name") -Destination $fixtureCore
    }
    [IO.File]::WriteAllText((Join-Path $fixtureTemplates 'checklist-template.md'), '# Synthetic checklist')
    $fixtureLocator = Join-Path $fixture '.specify/feature.json'
    [IO.File]::WriteAllText($fixtureLocator, '{"feature_directory":"specs/002-resource-object-commit","keep":"synthetic"}')
    $fixtureLocatorHash = (Get-FileHash -LiteralPath $fixtureLocator).Hash
    [IO.File]::WriteAllText((Join-Path $fixtureFeature 'spec.md'), '# Synthetic specification')
    $realRunner = $runner
    $runner = Join-Path $fixtureTools 'spec-kit.ps1'
    Push-Location $fixture
    try {
        foreach ($stage in @('clarify','plan')) {
            $result = (& $runner -FeatureDirectory $feature -Action Prerequisites -Stage $stage | ConvertFrom-Json)
            Assert-True ($result.FEATURE_DIR -eq $fixtureFeature) "spec-only $stage does not require its future plan/tasks"
        }
        foreach ($stage in @('tasks','analyze','implement','converge','checklist','taskstoissues')) {
            Assert-Fails { & $runner -FeatureDirectory $feature -Action Prerequisites -Stage $stage } 'requires nonempty plan.md'
        }
        [IO.File]::WriteAllText((Join-Path $fixtureFeature 'plan.md'), '# Synthetic plan')
        $result = (& $runner -FeatureDirectory $feature -Action Prerequisites -Stage tasks | ConvertFrom-Json)
        Assert-True ($result.STAGE -eq 'tasks') 'tasks can be generated when tasks.md is absent'
        foreach ($stage in @('analyze','implement','converge','taskstoissues')) {
            Assert-Fails { & $runner -FeatureDirectory $feature -Action Prerequisites -Stage $stage } 'requires nonempty tasks.md'
        }
        [IO.File]::WriteAllText((Join-Path $fixtureFeature 'tasks.md'), ' ')
        Assert-Fails { & $runner -FeatureDirectory $feature -Action Prerequisites -Stage analyze } 'requires nonempty tasks.md'
        [IO.File]::WriteAllText((Join-Path $fixtureFeature 'tasks.md'), '# Synthetic tasks; completeness still needs agent review')
        [IO.File]::WriteAllText((Join-Path $fixtureFeature 'plan.md'), '')
        Assert-Fails { & $runner -FeatureDirectory $feature -Action Prerequisites -Stage analyze } 'requires nonempty plan.md'
        [IO.File]::WriteAllText((Join-Path $fixtureFeature 'plan.md'), ' ')
        Assert-Fails { & $runner -FeatureDirectory $feature -Action Prerequisites -Stage tasks } 'requires nonempty plan.md'
        [IO.File]::WriteAllText((Join-Path $fixtureFeature 'plan.md'), '# Synthetic plan')
        [IO.File]::WriteAllText((Join-Path $fixtureFeature 'spec.md'), '')
        Assert-Fails { & $runner -FeatureDirectory $feature -Action Prerequisites -Stage clarify } 'requires nonempty spec.md'
        [IO.File]::WriteAllText((Join-Path $fixtureFeature 'spec.md'), '# Synthetic specification')
        $env:SPECIFY_INIT_DIR = $fixture
        $env:SPECIFY_FEATURE_DIRECTORY = $feature
        $env:SPECIFY_FEATURE = Split-Path $feature -Leaf
        $env:SPECKIT_PYTHON_EXECUTABLE = 'python'
        $beforeEnvironment = @{}
        foreach ($name in $names) { $beforeEnvironment[$name] = [Environment]::GetEnvironmentVariable($name,'Process') }
        $beforeTree = Get-TreeFingerprint @($fixture)
        $result = (& $runner -FeatureDirectory $fixtureFeature -Action Prerequisites -Stage Analyze | ConvertFrom-Json)
        Assert-True ($result.STAGE -eq 'analyze' -and $result.AVAILABLE_DOCS -contains 'tasks.md') 'absolute target and full official analyze prerequisites'
        Assert-True ((Get-TreeFingerprint @($fixture)) -eq $beforeTree) 'analyze prerequisites create no files or directories'
        foreach ($name in $names) {
            Assert-True ([Environment]::GetEnvironmentVariable($name,'Process') -eq $beforeEnvironment[$name]) "successful stage restores $name"
        }
        [IO.File]::WriteAllText((Join-Path $fixtureFeature 'plan.md'), '')
        Assert-Fails { & $runner -FeatureDirectory $feature -Action Prerequisites -Stage analyze } 'requires nonempty plan.md'
        foreach ($name in $names) {
            Assert-True ([Environment]::GetEnvironmentVariable($name,'Process') -eq $beforeEnvironment[$name]) "prerequisite failure restores $name"
        }
        Assert-Fails { & $runner -FeatureDirectory $feature -Action Template -TemplateName missing-synthetic-template 2>$null } 'Spec Kit Template failed'
        foreach ($name in $names) {
            Assert-True ([Environment]::GetEnvironmentVariable($name,'Process') -eq $beforeEnvironment[$name]) "child helper failure restores $name"
        }
        Assert-Fails { & $runner -FeatureDirectory $feature -Action Prerequisites -Stage analyze -PythonExecutable 'missing-python-for-synthetic-check' } 'Python interpreter not found'
        foreach ($name in $names) {
            Assert-True ([Environment]::GetEnvironmentVariable($name,'Process') -eq $beforeEnvironment[$name]) "failed stage restores $name"
        }
        [IO.File]::WriteAllText((Join-Path $fixtureFeature 'plan.md'), '# Synthetic plan')
        foreach ($equivalent in @(($feature + '/'),($fixtureFeature + [IO.Path]::DirectorySeparatorChar))) {
            $env:SPECIFY_INIT_DIR = $fixture + [IO.Path]::DirectorySeparatorChar
            $env:SPECIFY_FEATURE_DIRECTORY = $equivalent
            $result = (& $runner -FeatureDirectory $feature -Action Prerequisites -Stage analyze | ConvertFrom-Json)
            Assert-True ($result.FEATURE_DIR -eq $fixtureFeature) 'equivalent inherited paths with trailing separators accepted'
            Assert-True ($env:SPECIFY_FEATURE_DIRECTORY -eq $equivalent -and
                $env:SPECIFY_INIT_DIR -eq ($fixture + [IO.Path]::DirectorySeparatorChar)) 'equivalent caller path spellings restored exactly'
        }
        Assert-True ((Get-FileHash -LiteralPath $fixtureLocator).Hash -eq $fixtureLocatorHash) 'synthetic locator unchanged after success and failure'
    } finally {
        Pop-Location
        $runner = $realRunner
    }
    Assert-True ((Get-FileHash -LiteralPath $locator).Hash -eq $hash) '002 locator remains byte-identical'
    Assert-True ((Get-TreeFingerprint $protected) -eq $protectedHash) 'generated skills, templates, presets and official helpers remain byte-identical'
    [PSCustomObject]@{ Result='passed'; Assertions=$count; Scope='Per-stage helper prerequisites, negative context, no-persist, zero-artifact analyze and environment restoration; no skill execution or product acceptance' } | ConvertTo-Json -Compress
} finally {
    foreach ($name in $names) { [Environment]::SetEnvironmentVariable($name,$initial[$name],'Process') }
}
