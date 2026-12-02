# 开发、验证与文档维护

本页是构建/调用/验证及受控文档工具的唯一操作说明，不是需求、架构、权限或进度 owner。产品边界见[产品范围](<product.md>)，目录契约见[specs 规范](<../specs/AGENTS.md>)，当前权限只认[项目授权](<../.specify/memory/authorization.md>)。按所做操作读取相应章节，不要求每次开工通读本页。

<a id="shared-preview-inputs"></a>
## 从两个会话递交共同预览输入

两个会话都调用主 Host 检出中的 `tools/preview_train.py`（Git 2.38+、Python 3.9+）。在该 Host 根运行下面的 PowerShell 示例。第一次以双方选定的基线初始化，此后目录及历史由各会话共享。`HEAD` 表示该仓已提交的版本。涉及已有未提交源码时按独立文件递交。

```powershell
python -B tools/preview_train.py init --host HEAD --workbench HEAD
python -B tools/preview_train.py add --host feature/agents
python -B tools/preview_train.py add --host feature/market --workbench feature/market
python -B tools/preview_train.py status
```

`add` 支持明确选择同仓 Git worktree，例如 `--workbench-from E:/dev/market --workbench-file src/features/resources/ResourceMarketPage.tsx`。重复 `--workbench-file` 可递交多个工作区文件；删除使用 `--workbench-delete`。Host 的对应参数以 `--host-` 开头。文件递交以该工作树的 HEAD 为父，用所列文件的磁盘字节构成独立改动。若与已接收版本在相同位置产生冲突，先基于已接收的改动协调源码，再递交。不同会话都指定主检出中的同一脚本路径。在 `.data/shared-preview` 维护源提交与树、累计序号和私有 Git 对象。磁盘空间须容纳首次选入的提交历史及后续增量。

`python -B tools/preview_train.py checkout --revision 2` 可将对应版本的两个源码目录放入全新隔离目录，按命令输出定位该对输入。需要在接收前查看两个已有提交如何组合，可运行 `python -B tools/preview_inputs.py --help`。

两会话均可在主 Host 检出运行 `python -B tools/preview_train.py build`，以最新累计输入构建隔离候选。`build --revision 2` 复核指定的历史版本。若构建期间累计输入推进，重新运行 `build` 检查新组合。`status` 返回累计 `revision`、最近构建尝试和通过验证的候选。默认使用离线缓存。若 pnpm 缺少发布策略元数据，可显式运行 `python -B tools/preview_train.py build --allow-registry-metadata`，在隔离缓存中使用公共 npm 注册表并按同一锁文件安装，安装脚本保持禁用。构建失败时命令返回非零，以该次记录定位构建阶段，原就绪版本仍供开发预览使用。实际运行版本由启动器记录。[阶段和运行验收](<../specs/003-m6-client-integration/tasks.md#shared-development-preview>)

在主 Host 根用 PowerShell 7 运行 `./tools/build-launcher.ps1 -SharedPreview -PublicOrigin http://127.0.0.1:48671 -SourceOrigin http://127.0.0.1:48672`，示例中的两个端口须空闲。脚本生成独立的管理器包和开发 Home。按输出找到包目录，在其中运行 `./aboard-launcher.exe --manager --runtime "$PWD/runtime.json"`。初次选开发模式并启动，后续两会话继续用上面的 `add` 和 `build` 递交改动。构建就绪后，在同一管理器点「应用就绪版本」。自动化可沿用下节的公开控制协议，以 `build` 选入已通过检查的候选，再用相应的 `buildOperationId` 执行 `reopen`。窗口分别显示已接收、已就绪及实际运行的序号。构建报错时仍可在原页面检验上一代，修复后递交新输入并重新构建。目前的同页热更新条件是 Host 三件产物及其源码树一致，且 Workbench 仅修改现有页面或组件 `.tsx` 中一处受支持的展示文案。其余通过构建的改动使用受控切代，仍从这个开发启动器和原入口打开工作台。

<a id="agent-development-control"></a>
## Agent开发闭环：公开控制协议与GUI接手

本节说明[原启动器命令入口](<../cmd/aboard-launcher/control_cli_windows.go>)及[同一controller协议](<../cmd/aboard-launcher/control.go>)的实际调用方式。需求与验收边界见[US15](<../specs/003-m6-client-integration/spec.md#agent-development-loop>)，当前批准只见[唯一授权](<../.specify/memory/authorization.md#003-agent-development-loop-20261118>)，实现和真实验收状态只见[原tasks](<../specs/003-m6-client-integration/tasks.md#current-state>)；以下可执行示例不构成真实运行证据。

使用已经按本页构建入口生成且校验通过的新独立产物及其绑定runtime；不要把新协议示例指向旧EXE、用户当前包／活实例、旧unknown或真实数据。`--help`只打印公开命令帮助；`--manager --runtime <runtime.json>`启动可观察的原生GUI管理进程；`--control --runtime <runtime.json>`是另一个独立命令进程，只经重定向stdin接收一个至多16384字节的JSON请求，在stdout写一个JSON回执，不另起管理器。无角色参数仍为原GUI入口。runtime在命令交付前仍须通过原manifest校验，缺失、漂移或不适用不能用跳过校验替代。

下例在PowerShell中保留原管理进程对象，并为每次命令创建新的独立进程；两个绝对路径是合成示例，执行者应替换为本轮已核验的独立产物和runtime。请求只经stdin传入，不拼入shell或命令行；示例不输出秘密、URL或原始错误。

```powershell
$launcher = 'E:\synthetic-us15\package\aboard-launcher.exe'
$runtime = 'E:\synthetic-us15\package\runtime.json'
function Invoke-Launcher {
    param([string[]]$RoleArguments, [string]$RequestText = '')
    $psi = [System.Diagnostics.ProcessStartInfo]::new()
    $psi.FileName = $launcher
    $psi.UseShellExecute = $false
    $psi.RedirectStandardInput = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.StandardInputEncoding = [System.Text.UTF8Encoding]::new($false)
    foreach ($argument in $RoleArguments) { $psi.ArgumentList.Add($argument) }
    $process = [System.Diagnostics.Process]::Start($psi)
    try {
        $stdout = $process.StandardOutput.ReadToEndAsync()
        $stderr = $process.StandardError.ReadToEndAsync()
        $process.StandardInput.Write($RequestText)
        $process.StandardInput.Close()
        $process.WaitForExit()
        $text = $stdout.GetAwaiter().GetResult()
        $null = $stderr.GetAwaiter().GetResult()
        if ($process.ExitCode -ne 0) { throw 'launcher command did not complete normally' }
        return $text
    } finally { $process.Dispose() }
}
function Invoke-Control {
    param([System.Collections.IDictionary]$Request)
    $json = ConvertTo-Json -InputObject $Request -Compress -Depth 8
    $text = Invoke-Launcher -RoleArguments @('--control', '--runtime', $runtime) -RequestText $json
    return ($text | ConvertFrom-Json)
}
$helpText = Invoke-Launcher -RoleArguments @('--help')
$managerInfo = [System.Diagnostics.ProcessStartInfo]::new()
$managerInfo.FileName = $launcher
$managerInfo.UseShellExecute = $false
foreach ($argument in @('--manager', '--runtime', $runtime)) { $managerInfo.ArgumentList.Add($argument) }
$manager = [System.Diagnostics.Process]::Start($managerInfo)
$status = Invoke-Control @{version = 1; action = 'status'}
$capabilities = Invoke-Control @{version = 1; action = 'capabilities'}
```

管理器初始化完成前，查询可能返回`rejected/not_running`；这不授权命令自动启动另一个管理器。查询`status`／`capabilities`可省略`target`，由已验证runtime填入；其他动作必须显式携带回执中的`target`。每个请求固定`version:1`，拒绝未知字段、重复键、null、尾随JSON及不属于该动作的字段。Agent／操作标识均须匹配`^[A-Za-z0-9][A-Za-z0-9._-]{0,63}$`；不使用token、URL或路径充当标识。

变更动作完整携带`target, agentId, instanceId, sessionId, generation, revision, operationId`。每次新动作先查询当前状态，再显式创建新的操作标识并保存原请求；不要从旧回执推算revision。下例首次`acquire`只适用于owner尚未分配的实例，后续动作须由当前获授的同一Agent执行。各段应逐项运行、检查回执与GUI后再推进，不能把`accepted/running`当作阶段完成。

```powershell
$agentId = 'synthetic-agent-1'
function New-ControlMutation {
    param([string]$Action, [string]$OperationId)
    $current = Invoke-Control @{version = 1; action = 'status'}
    if ($current.result -ne 'completed') { throw 'current manager status is unconfirmed' }
    return [ordered]@{
        version = 1; target = $current.target; action = $Action; agentId = $agentId
        instanceId = $current.control.instanceId; sessionId = $current.control.sessionId
        generation = $current.control.generation; revision = $current.control.revision
        operationId = $OperationId
    }
}
$acquireRequest = New-ControlMutation 'acquire' 'acquire-001'
$acquired = Invoke-Control $acquireRequest
$startRequest = New-ControlMutation 'start' 'start-001'
$startRequest.mode = 'development'
$started = Invoke-Control $startRequest
```

`select-mode`另外要求`mode:normal`或`mode:development`；`start`的可选`mode`只接受`development`。其余有限动作是`build`、`reopen`、`stop`、`open-workbench`、`recover`和`exit`；`recover`须显式携带`confirmRecovery:true`并遵守原恢复身份及journal检查，不能因查询失败自动执行。能力查询与实际前置不满足时应保留拒绝，不能假设所有绑定产物都提供开发构建。

服务ready后，用开发工具在本轮获准的独立真实源码副本完成所需Go／Workbench改动；启动器只执行其绑定的受支持构建，不接受任意shell、源码路径或产物URL。`build`完成产生候选后，`reopen`必须引用同一Agent成功构建的原`buildOperationId`；controller在原Stop前及原Stop／物理排空后分别核候选，旧generation未结束或资源未确认排空不能启动新generation。只改叶样式的HMR证据不能代替Go构建／有序重开及完整开发闭环。

```powershell
$buildRequest = New-ControlMutation 'build' 'build-001'
$buildReceipt = Invoke-Control $buildRequest
$buildQuery = @{
    version = 1; target = $buildRequest.target; action = 'operation'; agentId = $agentId
    instanceId = $buildRequest.instanceId; operationId = $buildRequest.operationId
}
$buildReceipt = Invoke-Control $buildQuery
# 如仍accepted/running，继续用同一个buildQuery只读调查；确认completed后再执行下面一段。
if ($buildReceipt.result -ne 'completed') { throw 'build operation has not completed' }
$reopenRequest = New-ControlMutation 'reopen' 'reopen-001'
$reopenRequest.buildOperationId = $buildRequest.operationId
$reopened = Invoke-Control $reopenRequest
```

顶层`result`为`accepted/running/completed/rejected/failed/unknown`之一，须结合`reason`、`action`和`stage`解释。`status`／`capabilities`顶层`completed`只表示查询完成，最新操作结果仍在`control.result`；不能据此判断构建成功。`control`还分别携带owner、Agent、会话、代次、revision、当前操作及`controlTransferred`、`operationPending`。`facts.serviceReady`、`generationEnded`、`sessionResourcesEnded`、`candidateAvailable`与`managerExiting`是独立事实，不以停止按钮状态、进程仍在、候选存在或某一receipt代替其他事实。

没有收到可信回执时，交付不明为`unknown/delivery_unconfirmed`，回复不明为`unknown/reply_unconfirmed`。此时保留原请求及原`operationId`，先按上例`operation`查询；该查询只带`agentId, instanceId, operationId`及公共字段，不带`sessionId/generation/revision`。查不到或Agent不匹配返回`unknown/operation_unconfirmed`，实例不匹配拒绝，均不能推断动作未执行。精确相同的规范化完整请求重复使用同一ID会返回原操作；同ID改字段为`operation_conflict`，不得改ID重发unknown来制造新操作。实例内最多保留256项直到实例结束，不驱逐旧项；满额新操作返回`operation_capacity`，不能借换ID、重启或清状态绕过调查边界。

GUI可观察同一控制状态，并可随时点“接手控制”，不受普通操作pending锁阻塞；接手使owner变为human、会话与revision更新，已开始的构建／Stop仍保留真实尾及排空事实。旧Agent不能自动acquire回来。DSH 会话通过[本机插件](<../cmd/aboard-launcher/dsh-bridge/README.md>)申请一次操作，GUI 展示会话标题和动作。用户选择「仅允许本次」后，申请方可读取最新状态并执行获准动作。申请和单次许可分别在两分钟后失效。窗口每两秒读取活动，超过十五秒未获更新时显示未知。用户无需填写 Agent ID。`controlTransferred`与`operationPending`分别表示控制转交及旧操作仍在进行，不能从最新`result`相互推断。

`stop`和`exit`仍走原controller的有序Stop／排空；重复Stop或已经停止中的新中断保持原拒绝／pending语义。`exit`回执与管理进程实际结束分开观察：

```powershell
$exitRequest = New-ControlMutation 'exit' 'exit-001'
$exitReceipt = Invoke-Control $exitRequest
# 仅在回执及原Stop/排空事实已确认后，观察最初保留的manager；超时不强杀或重发Exit。
$managerEnded = $manager.WaitForExit(30000)
if (-not $managerEnded) { throw 'original manager exit is unconfirmed' }
$managerExitCode = $manager.ExitCode
```

命令进程退出码0仅表示JSON回执写出，`rejected/failed/unknown`也可为0；回执写失败为2。还须分别记录原管理进程的首次Wait结果、退出码及资源事实；`managerExiting:true`、命令进程退出或窗口不可见均不证明原管理器及其资源已经结束。超时、未知及历史失败按原owner保留，不清现场、不强杀、不自动恢复。

## 工具来源与本地前提

- 固定 Spec Kit 1.2.1、AB Agent-first Baseline 0.1.0，官方来源 commit `9dca9bf42a031765ee5e5f2371137f2f26967e11`。默认不改官方生成技能、模板或脚本；项目适配只经原入口。安装/评审沿革见[冷基线](<baselines/spec-kit-20261017.md>)，它不授予安装、下载或初始化权限。
- 解释器、固定依赖和当前可达 image 均按下列入口校验；旧机器路径和 ignored 缓存不随 checkout 提供，不用历史成功冒充当前环境可用。文档检查只需 Python 3.9+ 与 Git；Spec Kit 入口另需其明确的 Python/PyYAML 前提。

## 源码使用入口与前提

目前没有通用安装包或独立的 `demo` 子命令。本机已有Wails薄启动控制窗口及保留的显式CLI；它们复用原Go生命周期和受控Workbench包，不是第二业务控制台、发行包或使用权／真人验收的代签。当前树不存在 `specs/001-host-workspace-foundation/quickstart.md`。

<a id="local-experience"></a>
### 本机图形启动入口

1. 日常双击项目根目录的 `Aboard.exe`。它从自身位置定位项目，调用 PowerShell 7，启动所选 GUI 后退出。命令行入口 [Start-Aboard-GUI.cmd](<../Start-Aboard-GUI.cmd>) 等待 GUI 退出。两个 GUI 入口均经[同一启动脚本](<../tools/start-launcher.ps1>)读取[当前默认包记录](<../tools/default-launcher-package.txt>)，再按所选包的 `launch.json` 校验启动器和运行配置的 SHA-256。启用或回退通过下文的更新命令写入选择记录。旧的单行包名记录仍可直接启动。临时试用候选包可向 CMD 入口传 `-Manifest <候选包的 launch.json 路径>`，仅对本次启动生效。记录无效、包缺失或校验失败时，启动脚本报错退出。首次准备或[入口源码](<../cmd/aboard-entry/main_windows.go>)变动时，在项目根的 PowerShell 中构建入口。忽略的构建产物和依赖需在本机准备。

   ```powershell
   # 项目根目录入口的暂存产物
   ./tools/go.ps1 -GoArgs @('build','-trimpath','-ldflags=-H=windowsgui','-o','.data/aboard-checkout-entry-staged.exe','./cmd/aboard-entry')
   ```

   发布根目录入口时，先备份旧文件，再将具有正常完整性级别的暂存产物同盘移入项目根目录并命名为 `Aboard.exe`，保留产物的文件属性。本机旧入口带有 Windows 低完整性标记，导致启动器无法打开 `launcher.lock`。
2. 窗口初始停止、默认普通模式，不自动启动Host／客户端／源码。选择开发模式并点击“启动”，等窗口显示就绪，核对版本与“本轮 Home”。在支持分入口的启动器中，普通模式的「打开工作台」打开本机实例，开发模式打开本机开发实例。就绪后，入口旁显示该实例的地址。点击入口或指定浏览器后，启动器显示打开请求的结果。新打开的本机标签页会自动连接。验证市场时，在“资源市场”选 Skills 和 Anthropic Skills，点击“搜索”，打开 `pdf` 详情后点击“读取正文”。若页面提示未连接或连接已失效，从就绪的启动器再次点击“打开工作台”。普通模式无需 Node 或 Vite。
3. 正常结束用启动器“停止”；关窗口可“取消”或“停止后关闭”。关闭浏览器标签不等于停机。unknown不强杀、不重复Stop、不清marker或自动恢复；原CLI高级入口仍保留其显式身份／journal恢复检查，不能用新版通过改签旧测试现场。
4. **当前开发模式读取相邻的[真实Workbench源码](<../../aboard-workbench/>)，不再指向验收副本。** 开发要求已有Node 24.22.1及该仓库的固定依赖，不自动安装；每次运行只创建新的独立optimizer cache，不复用／清理旧共享cache。样式／叶组件沿原HMR，连接核心按原reload边界且不自动重配对；新独立合成副本已取得CSS／叶／核心reload及原helper／浏览器完整退出；此前两个core后收尾失败现场仍保留，未因新通过判定历史原因，亦未宣称同Wails／默认浏览器Workbench完整验收。开发模式同时显示 Host 构建状态和两个仓库最近 90 秒内观察到的源码变化。首次启动已打包的 Host 若没有可核对的构建输入，待重建状态显示未确认。Workbench 一行仅反映配置的前端源码变化，热更新是否成功以工作台页面为准。“仅构建”和“重建并重启 Host”均由用户点击触发。普通模式使用固定产品包。
5. 图形启动器以所选包的 `runtime.json` 中的 `homeBase` 为准，普通与开发模式各自使用独立目录。本机更新沿用当前包配置的 Home、源码和端口。临时体验不同 Home 时使用该包自己的清单。三主题只影响启动器，浅深／系统偏好跨正常重开保留，不触发服务操作。来源notice随程序目录，视觉复用不代公开许可或发行。

6. 开发资产会忽略并剥离浏览器自动附带的Cookie，不把Cookie当授权或转给Vite；业务认证及跨站检查不变。若使用的是修复前已打开的窗口，先正常“停止”并关闭启动器，再从项目根目录的 `Aboard.exe` 重开；不会热替换活进程，也不需要清浏览器Cookie、删除数据或重新建立工作区。

完整当前范围及未闭门见[US10进度](<../specs/003-m6-client-integration/tasks.md#graphical-launcher>)。本机[构建器](<../tools/build-launcher.ps1>)每次写入新目录。普通启动无需 Go 编译器、Node 或 pnpm。固定入口与 CMD 包装需已有 PowerShell 7，图形启动器需已有 WebView2。

#### 自托管工作台

在支持分入口的启动器中，首页的「自托管站点」位于受管组件状态下方。在此检查状态或点击「打开自托管站点」，本机 Host 停止时也可使用。如果部署在同一台机器，仍通过这个独立入口访问站点。

在启动器中设置站点的 HTTPS 地址。该地址保存在当前启动器 Home，重开及同配置升级后仍有效。清除地址会显示未配置。「打开工作台」始终按当前模式打开本机实例。0.2.2 已支持地址保存，旧版的入口布局与目的地规则以所用包为准。

为独立包预置初始地址时，传入 `-SelfHostedOrigin https://workbench.example.org` 和全新的 `-OutputDirectory`。服务地址使用规范 HTTPS origin，浏览器入口固定为该站点的 `/app/`。通过 `./tools/start-launcher.ps1 -Manifest <新包目录>/launch.json` 启动支持分入口的候选包后，在「自托管站点」区域查看状态或打开页面。

「可初始化」表示部署方已签发有效令牌。「可登录」表示首个管理员已经建立。「初始化令牌已过期」时点击「打开恢复说明」，由部署方在服务机续签，再点击「刷新状态」。若显示「无法确认服务状态」，请检查服务版本、网络和系统信任的 HTTPS 证书。查看[服务机操作说明](<../../aboard-workbench/docs/development.md>)。

#### 本机启动器更新

开发版和日用版在本机各有独立的选择记录。使用[共享预览工具](<../tools/preview_train.py>)构建冻结的 Host 和 Workbench 后，成功且仍为最新的尝试会生成并选中开发包。若下一日用版本为 `0.2.11`，开发包的版本形如 `0.2.11-dev.42`，序号来自预览构建记录，失败尝试可以留下空号。开发包使用独立 Home 和端口。用普通模式试用同一份冻结产品。

```powershell
# 在 Host 项目根目录启动当前开发包
./tools/start-launcher.ps1 -Development
# 列出已保留的开发候选及完整尝试 ID
python tools/preview_train.py launcher-candidates
# 用列表中候选的 manifest 路径打开历史开发包
./tools/start-launcher.ps1 -Manifest <候选包的 launch.json 路径>
# 从已试用的候选生成日用包，记录输出中的 package 字段
python tools/preview_train.py promote-launcher --attempt <完整尝试 ID>
# 校验并启用生成的日用包
./tools/update-launcher.ps1 -Package <package 字段>
# 将上一个日用包设为下次启动包
./tools/update-launcher.ps1 -Rollback
```

历史候选依赖其冻结源码和产物仍可读取。生成日用包时复用选定候选的冻结产品，并继承当前日用配置。日用启用接受高于已启用历史版本上限的正式版。若某个开发候选的目标版本已经启用，要构建新的预览尝试以取得下一目标版本。根目录启动入口始终使用日用选择记录。

启用命令核对包内文件及配置，在新的隔离 Home 中打开候选窗口，收到当前构建的确认并等窗口正常退出后，将当前和上一包一同写入默认选择。失败时原选择仍可用。回退需已有上一包记录且该包仍通过校验。「关于」显示运行包与下次启动包的发行版本和构建标识。历史包依据现有构建标识或目录名识别。每次打开「关于」会重新读取选择记录。

支持更新提示的启动器在检测到已启用的新版后显示「立即重启」和「稍后」。点「稍后」可继续使用当前窗口，本次仍可在「关于」中重启，下次自然启动也会进入已选包。点「立即重启」后，如有 Host 正在运行，请先保存工作并确认中断。启动器正常结束旧进程，从根目录入口重开，校验新版窗口。打开后可在「关于」核对运行版本，按需点「启动」重新启动 Host。

若重启后没有看到新窗口，可手动打开项目根目录的 `Aboard.exe`。重启助手在 `.data/logs/launcher-restarts/<本次标识>/result.json` 记录最后一步、目标构建和核验结果。

使用早期启动器时，点「退出 Aboard」结束原进程，等它退出后再双击根目录 `Aboard.exe`。只关闭至托盘会保留原实例。

### 显式CLI高级入口（保留原行为）

以下操作正文描述保留的CLI，不是上面的图形默认启动和关闭决定。默认数据路径及交互恢复提示也只适用于本小节。

1. 显式双击 [Start-Aboard-CLI.cmd](<../Start-Aboard-CLI.cmd>)。[原CLI启动脚本](<../tools/start-experience.ps1>)运行已验证的本机[薄编排工具](<../tools/experience/main_windows.go>)，启动独立Host和正常产品CLI，在默认浏览器打开“文本工作区”。本机已准备的精确helper字节无需每次重建；缺失或不匹配时才经项目runner离线构建，不安装或下载依赖。
2. 默认由启动器在本机浏览器自动接入，不用抄配对码；页面会立即清除启动链接的短期材料。进入后依次点“读取授权集合”→选择“独立体验工作区”→“获取打开用途前置”→“确认打开所选工作区”。US14候选实现中，每次明确“打开工作台”签发独立接入机会；刷新／复制以接续材料登记本页身份，业务凭据只保存在本页内存，工作区、草稿和确认不随之恢复，不自动保存或重发。无材料的直接地址显示未连接；失效页按连接提示从启动器重新打开，不复用旧链接。关闭单页与退出全部页面分别处理。此行为的[本批普通／开发真实业务闭环与普通Wails入口已验证](<../specs/003-m6-client-integration/tasks.md#multi-tab-connection>)；新[独立r10生产启动器](<../.data/launcher/us14-multitab-20261117-r10/aboard-launcher.exe>)已构建，可从独立目录双击体验，具体证据边界见[US14记录](<../specs/003-m6-client-integration/research.md#us14-recovery-20261116>)。当前默认选择及旧隔离包不因源码更新自动具备多标签能力。
3. “新建文本草稿”→填写标题/正文→“获取真实保存预览”→“明确确认此预览并保存”，再可“正式复读保存结果与列表”。“清理本地恢复线索”只清本地线索，不删除正式文本；未知保存不盲重发。
4. 用网页“退出客户端”→“确认退出客户端”。入口观察 CLI 首次物理结束后，只正常停止自己启动的 Host；下次双击直接保留同一工作区和记录，无需恢复确认。Host 专用窗口已隐藏，正常使用只保留启动器窗口；关标签页不等于退出。若直接关启动器窗口／中断，下一次双击会询问是否安全恢复：确认Y后只正常停止核对一致的原残留Host，再校验原数据继续打开；选N不改原进程或记录，不必手输恢复命令。活客户端／启动器、身份或配置不符时仍拒绝，不强杀。

默认数据/配置位于项目 `.data/experience/default/`，与验收数据库和旧 unknown 根隔离。不要手改生成配置、复制失效 PID 配置直接启动或删库“修复”；上次运行未确认结束时，普通入口仅提供上述明确恢复确认；配置被改、原归属不可证或原操作未知时，不自动重置／重新初始化／重发业务。它不接管其他 Host、不修改系统策略，不配置真实 Provider 或自动执行 AI 任务。当前是本机工作区/文本体验，不是通用发行包。

也可从项目根显式准备配置（完成后正常停机，下一次启动重新核身份），或选高级手工模式。`-NoBrowser`是受信本机调试／IPC入口，输出包含一次启动材料的链接；不要将其转存日志、发送他人或重复打开：

```powershell
& .\tools\start-experience.ps1 -PrepareOnly
& .\tools\start-experience.ps1 -NoBrowser
# 显式高级手工配对：在网页展开“高级连接”，只输入本次一次性码
& .\tools\start-experience.ps1 -ManualPairing
# 仅上次退出未确认、旧 Host 已结束时：保留原数据显式恢复并正常停机
& .\tools\start-experience.ps1 -Recover -PrepareOnly
# 可选 -Home 仅允许本项目 .data/experience/ 的独立子目录。
```

`-Recover`不清库、不重发原操作，也不把上次运行改签为正常退出：先核旧 Host 的精确 PID/出生时间已结束、生成配置字节未变，再原样保留旧未确认运行记录；新 Host 与当前认证下，以原普通冷准入校验现有 journal 的排他、完整性及原身份，读取者首次结束已确认后才继续。显式 `-Recover` 本身仍拒绝活旧Host；普通交互入口只有在无原活Launcher／客户端、原身份及配置归属均匹配且用户确认Y后，才先正常停止这个原残留再调用它。初始化／创建未确认、配置漂移、可见性未知或 journal 校验失败仍拒绝，不接管或修复。上述高级恢复准备成功后重新双击；普通入口确认恢复则直接继续打开。关闭窗口不保证自动排空，不把旧未确认改签正常。

已在全新 `check-*` 目录验证新固定包的自动接入／旧材料拒绝／导航刷新、公开保存／正式复读／清理、正常退出、显式恢复及新 Host／新认证后的正文保留，高级手工模式亦通过。系统浏览器实际调度与受控浏览器的完整业务观测分开记录，不冒称观察到用户默认浏览器的 DOM。R85／R86两批没有打开、恢复、迁移或修改既有默认体验数据；随后R87按用户明确批准正常停止精确原残留并保原归档／数据恢复默认体验。当前入口已切新退出重开helper，旧运行版本不被覆盖，下一次显式启动才选择新字节。一次启动材料不是 Host bearer，不进普通终端提示；初始链接仍可能被操作系统或浏览器内部记录，不能宣称清除这些内部历史。后续已另用真实系统Firefox验证自动pair200及原生Context成功，并以新r4包复验自动／手工各两轮；原空Origin／外站拒绝门未放宽。证据与原失败见[自动接入验证](<../specs/003-m6-client-integration/research.md#r85-local-auto-entry-package>)、[Firefox修复](<../specs/003-m6-client-integration/research.md#r86-firefox-local-auto-entry>)及[退出重开修复](<../specs/003-m6-client-integration/research.md#r87-experience-exit-restart>)；来源／许可与真人接受仍按原 owner，不以一键入口扩大权限。

### 构建（开发入口，须先具备本地环境）

工程验收支持范围为 Windows amd64、本地直连 NTFS、普通非重解析目录；固定 Go 1.27.2、SQLite 3.53.4，以及配套的 [Windows 刷写兼容修正](<../tools/compat/README.md>)。构建必须从项目根经[项目 runner](<../tools/go.ps1>)执行，不能用遗漏兼容输入的普通 Go 构建替代。

下例仅供已准备好固定 Go 工具链、依赖缓存和兼容源的开发环境；`GOPROXY=off` 不会补齐缺失依赖。新 checkout/worktree 没有主目录的 ignored 缓存，缺环境应先停止核对，不自动下载、安装或借用别处缓存冒充验证。本次未执行这些命令。

```powershell
$env:GOPROXY = 'off'
& ./tools/go.ps1 -GoArgs @('build','-o','.data/logs/001-validation/acceptance-host.exe','./cmd/aboard-host')
if ($LASTEXITCODE -ne 0) { throw 'build failed' }
```

### init / serve / 认证

[生产 CLI](<../cmd/aboard-host/main_windows.go#L18-L42>)与[显式安装恢复入口]（待入库引用：`cmd/aboard-host/recovery_windows.go#L56-L89`；提交树缺失，非可导航证据）接受以下语法（占位符不是现成配置）：

```text
aboard-host init --config <trusted-config.json>
aboard-host serve --config <trusted-config.json>
aboard-host recover-installation --config <trusted-config.json> --request <original-upgrade.json>
```

- [受信配置](<../internal/host/config_windows.go#L22-L79>)要求 `installationRoot`、`allowedRoots`、`listen`、`pipeName`，可选 `clientListen` 指定独立客户端 TLS 监听；要求规范的 Windows 本地绝对路径、loopback 监听地址及 `aboard-g5-` 前缀 pipe 名。配置来自受信操作员，不是 HTTP 请求；`allowedRoots` 只限制位置，不自行授予业务权限。
- `init` 显式创建全新安装，要求安装根尚不存在；不是工作区 create，也不是残留修复/重新初始化命令。`serve` 只打开既有有效安装，不因缺库/坏材料自动补建，见[安装生命周期](<../internal/installation/store.go#L62-L150>)。
- `recover-installation`仅供原升级中断后的显式维护：真实当前操作员、原key、预览后精确确认及原owner排空；不重放升级、不自动修复普通open/serve，也不是通用备份恢复。约束见[002设计](<../specs/002-resource-object-commit/plan.md#421-安装中断后的显式冷恢复引导>)。
- loopback 不等于免认证。[受保护 named pipe](<../internal/installation/security/pipe_windows.go#L183-L260>)核验本机身份、DACL 与预期服务端进程后交付短期 bearer；随后 HTTP 逐请求校验当前权限及明确工作区/action，拒绝 Origin/Cookie 等浏览器入口，见[实际授权边界](<../internal/installation/auth.go#L260-L281>)。bearer 不应进入命令参数、环境、文件或日志。
- 未提供 `console`/`login` CLI；现有认证客户端在[验收 harness](<../tests/acceptance/harness_windows_test.go#L461-L501>)中，不是可直接分发的用户客户端。[console helper](<../tests/acceptance/console_windows_test.go>)仅为测试进程正常停机服务，不是交互控制台。取消等待或终止进程也不能冒称业务已回滚或物理排空。

### 纯合成闭环入口（工程演示，不是产品 demo）

[既有验收说明](<../tests/acceptance/README.md>)记录构建与环境变量前提；其中带日期的 partial 截面保留为历史，当前完成状态以 001 最终汇总为准。[完整两区保存/重启场景](<../tests/acceptance/save_restart_windows_test.go#L84-L105>) `TestV011IndependentCompleteSaveRestart` 使用正常生产 CLI、受保护认证与公共 HTTP，自动在 Git 忽略的诊断目录创建全新合成安装/工作区；不是打开用户现有目录或真实数据库。

运行此单场景前必须已有符合要求的生产 image，并按既有说明配置 `ABOARD_ACCEPTANCE_HOST_EXE`；未配置会 **skip，不是通过**。其他场景可能另需 tag/helper image，不能把这一个场景或 smoke 当作整套验收。此处只提供已有入口，不新增演示程序、测试 fixture 使用路线或第二验收体系。

<a id="非目标"></a>

## 支持与限制

- 已通过结论仅限上述固定 Windows/NTFS profile；Linux/macOS、网络盘、云同步、多 Host 同区协同写、跨机继承权限均未因此获得支持。
- 固定 `CGO_ENABLED=0` 下实际 race 命令 exit 2（`-race requires cgo`），**race 未执行**，不记为通过。硬断电、全系统 IO trace、未定义 SLA、跨版本/跨 profile 与恶意原生代码沙箱不在通过声明内。
- 历史 native/old pipe 233、Unauthorized 及停机 rename AccessDenied 尚未定位根因；后续有限复验通过不代表永久可靠或已修复这些历史问题，详见[保留风险](<../specs/001-host-workspace-foundation/plan.md#L340>)。
- 工作区隔离不等于共享 Host 进程故障独立；crash/OOM/磁盘满可能影响多个区。对象功能的实现及未验范围只见[002当前状态](<../specs/002-resource-object-commit/tasks.md#当前状态>)；通用文件 Apply、Build/Studio、插件/Provider/Run、通用备份恢复与旧库迁移仍按[总体范围](<product.md>)归属后续阶段。

<a id="流程入口"></a>

## Spec Kit 流程入口

各 Agent 以本仓为工作目录，在已有授权内独立推进所属 Spec Kit 阶段；共享文件、接口或运行资源的冲突局部协调，不设全仓主 Agent 放行。在该会话确认 `/speckit-constitution`、`/speckit-specify`、`/speckit-clarify` 等技能实际可见，再按[唯一授权记录](<../.specify/memory/authorization.md>)和目标任务推进；技能不是终端程序。父目录不会自动聚合子仓技能，工作目录切换不等于技能已加载。

[locator](<../.specify/feature.json>)保留 `specs/002-resource-object-commit`；003客户端任务必须显式指定 `specs/003-m6-client-integration`，不因派单切换共享指针。`SPECIFY_INIT_DIR`、`SPECIFY_FEATURE_DIRECTORY` 或 `SPECIFY_FEATURE` 与目标冲突时先调查；不静默忽略旧环境或用Git分支名猜功能。

[项目自有入口](<../tools/spec-kit.ps1>)提供阶段前置适配及 Context、Check、Template 诊断；本地可读仍不等于已纳入提交树。**统一调用契约**：无论由ab-run选择还是直接调用某个skill，每次进入已有功能的具体阶段，先用`Prerequisites + Stage + 显式FeatureDirectory`；生成技能中的直接路径/前置helper调用以该阶段入口替代，模板helper用本入口的Template。不得在入口返回后裸跑官方helper，也不得把之前Context的临时环境当成当前上下文。入口在同次子进程树中强制no-persist，不改官方生成脚本、模板和技能，不执行或加载技能；技能仍在Agent会话按唯一授权及宪章生命周期门执行。须从本仓根运行，例如：

```powershell
# 002仍为默认locator；每次调用都显式003，结束恢复，不落盘切换。
# 当前只进入哪个阶段就检查哪个；下面不是自动启动/串行执行两个技能。
& ./tools/spec-kit.ps1 -FeatureDirectory specs/003-m6-client-integration -Action Prerequisites -Stage plan
& ./tools/spec-kit.ps1 -FeatureDirectory specs/003-m6-client-integration -Action Prerequisites -Stage analyze
# 兼容诊断不替代所选阶段的前置检查；模板仍经同一no-persist入口。
& ./tools/spec-kit.ps1 -FeatureDirectory specs/003-m6-client-integration -Action Context
& ./tools/spec-kit.ps1 -FeatureDirectory specs/003-m6-client-integration -Action Check
& ./tools/spec-kit.ps1 -FeatureDirectory specs/003-m6-client-integration -Action Template -TemplateName spec-template
# 工具回归，不执行技能、不运行Host/native/browser或产品测试。
& ./tools/spec-kit.tests.ps1
```

`-Stage`只与`-Action Prerequisites`成对使用，接受下表阶段（不带`speckit-`前缀）；参数冲突或目标/环境冲突硬失败，不回退到002、分支名或最新目录。保留官方JSON关键字段，另返回`STAGE`、`SKILL`、`STAGE_EXECUTED=false`和结构检查边界；返回skill名称不证明技能可见或已加载。

| 既有功能阶段 | 实际结构前置与调用 |
| --- | --- |
| specify | 仅已有目录及spec文件的路径解析；不分配新功能 |
| clarify、plan | 非空spec；PathsOnly解析，不要求尚待生成的plan/tasks |
| tasks | 非空spec/plan；原普通helper的RequireSpec，不要求已有tasks |
| analyze、implement、converge | 非空spec/plan/tasks；保留原普通helper的RequireSpec、RequireTasks、IncludeTasks，不用PathsOnly代替 |
| checklist | 非空spec/plan；保留原普通helper的plan前置及checklist-template组合输出 |

完整tasks、澄清、明确批准、逐项宪章检查、当前analyze、依赖与验收等仍由Agent核对，文件非空或JSON成功均不能代判；只进入已授权阶段，不自动补前置/跨阶段。analyze只读，不生成报告、修复或更新locator。converge的原tasks写入边界不变；taskstoissues已弃用，前置检查不授权创建外部issue。constitution属仓级治理，须核专门授权，不伪装为功能阶段；所需模板可直接只读读取。新功能创建不在本入口范围内，须按已授权specify规则处理，禁止借旧生成helper改002共享指针或创建分支；若确需改变共享locator，先取得该变更的明确授权，创建后再使用已有功能入口。

由 ab-run 选择或直接调用技能时，在所选阶段执行以下核对，范围限本阶段和实际差集：

- `plan` 写清验收所用的实际入口、可观察的产品结果和必要的验证条件。按普通开发、合成验证、真实联验各自的用途交代证据边界。
- `tasks` 写清串行依赖所需的具体产出、消费方和可用条件。按写集、输入和运行资源识别局部冲突，安排独立工作并行。
- 新增或实质改动的任务若以本功能 FR／SC 为当前验收依据，在原任务行末追加 ` | 当前依据: FR-001, SC-001`（替换为实际编号；不是任务间 `Depends on`）。同功能 spec 的 FR／SC 定义条目可用行末 ` | 拟议` 暂存；激活时去掉新条款的拟议标记，在旧条款原行加 ` | 已退役: FR-002`（实际现行同功能后继）或 ` | 已退役: 撤回`，并迁移明确消费旧条款的现行任务与验证。保留原编号、历史证据及不受影响的完成项；仅作历史说明的引用不加当前标记。跨功能／跨仓后继按现有链接和交接记录复核，不填假本地编号。
- `analyze` 在原有只读复核中检查后续授权是否已取代相关旧条款、同 ID 的实质变化是否影响原验收与证据、依赖是否有实际阻塞依据、已宣称的验证是否与证据覆盖的场景和输入一致。跨仓完成声明核到消费方实际接收的同一契约版本／指纹及对应结果；缺证据不等于验收通过。
- `implement` 从首个未闭的验收门推进，按本次改动和有效证据确定复验差集，集中回填原 tasks 与受影响的 plan。实际失败与观察器故障按[复验与集中执行](<#复验与集中执行>)处理。

入口按 `-PythonExecutable` → 进程级 `SPECKIT_PYTHON_EXECUTABLE` → 兼容旧变量 `SPECKIT_PYTHON` → PATH 中 `python` 的顺序选择已有解释器，并核验Python3且可导入PyYAML；拒绝商店占位程序，不安装依赖。任一显式配置无效则失败、不静默回退。入口临时设置解释器、显式功能及`SPECIFY_FEATURE_NO_PERSIST=1`，成功/失败均恢复调用进程环境。只有Template或checklist模板组合创建本仓ignored临时目录；analyze等无模板前置不创建诊断目录或文件。入口能约束经过它的helper子树，不能拦截任意shell绕行、改变后续独立调用的环境、授予权限或证明Agent实际遵循语义门；根规则是代理调用契约，不是OS沙箱。

Spec Kit 1.2.1 / AB Agent-first Baseline 0.1.0 的安装属于[已有工具基线记录](<baselines/spec-kit-20261017.md>)，不是 Host 运行证据。2026-10-29核对新位置的 `.data/tools-bin/specify.exe` 缺失；既有技能/脚本仍可按上面检查，CLI安装维护命令不能照抄历史机器路径或擅自重初始化。已生成的 bundled workflow 不等于当前已启用流程，不能用它省略本仓 clarify/批准/analyze 门。

## Workbench技术候选核查

在Host根目录，按[003原设计](<../specs/003-m6-client-integration/plan.md#local-development>)明确选择当前producer材料v2输入（不是开发CLI配置版本），使用[既有接收器](<../tools/receive_workbench.py>)的独立`candidate`模式；不把新材料伪装成旧selected-v2／completion。以下尖括号为调用者先独立观察并替换的值，不自动选latest或重签旧pins：

```text
python -B tools/receive_workbench.py candidate --base <Workbench根> --directory delivery/wb-dev-frontdoor-20261105-r1 --materials delivery/wb-dev-frontdoor-20261105-r1-materials --ready-pin <build-ready原始SHA256> --materials-pin <materials-manifest原始SHA256> --inventory-pin <material-inventory原始SHA256> --host-root <Host根>
```

如消费后置治理差集，追加成对`--governance delivery/wb-dev-frontdoor-20261105-r1-governance-delta --governance-pin <治理manifest原始SHA256>`。输出只记录精确候选闭包／生成绑定／有限当前Host差异、producer原结果及边界；exit0不是Source／License／Go规范化Expected／运行或发行接受，不执行包脚本、不写complete。旧`completion`与`result`入口及原退出语义不改。命令结果、输入版本和仍缺的业务门回原tasks，不在此复制进度。

仅有明确新生产构建ready／fingerprint、没有材料包时，使用独立`build-candidate`，不假造materials或把build-ready当completion：

```text
python -X utf8 -B tools/receive_workbench.py build-candidate --base <Workbench根> --directory delivery/wb-preload-build-<明确标识> --ready-pin <ready原始SHA256> --fingerprint-pin <fingerprint原始SHA256> --host-root <Host根>
```

该模式仅允许明确的 `delivery/wb-preload-build-<标识>` 或 `delivery/chrome-align-<标识>`，两者都拒latest、绝对路径、遍历和别名；不影响其他接收模式。仅核有限当前完整构建图、精确资产／五旁车闭包、receipt五生成／八Host输入与前后采样，不是冻结Source材料或Go规范化Expected；多JS仍守原资产上限。若本次producer明确将`third-party-licenses`纳入构建图，显式追加`--include-license-inputs`以核该目录全部输入、字节与前后采样；默认旧profile不自动扩大，不能跳过遗漏或只选部分许可文件。与ready同字节的包外pending可按producer协议保留，不清理、不计包成员；claim／complete冲突拒绝。输出schema与旧candidate分离，来源许可／运行／联合／用户／发行仍未接受，不执行包、不建complete／Expected。结果回[003原tasks](<../specs/003-m6-client-integration/tasks.md#current-state>)，本页不复制当前状态。

接收器自带合成保护可用`python -B tools/test_receive_workbench.py`；定位复验可在其后给原unittest类／method选择器，说明复用依据而不冒称全套重跑。子解释器的UTF8输出显式按UTF8解码，不以Windows父locale改变原0／1／2／3断言；原失败不改签。

## Go开发前门与Workbench资产来源

仅开发模式使用两进程：浏览器访问Go公开地址，三条业务API由Go直接处理，固定Vite来源只提供页面／模块／HMR；生产仍是Go固定静态包，不依赖Vite或Node。设计及结果分别见[原plan](<../specs/003-m6-client-integration/plan.md#local-development>)和[原tasks](<../specs/003-m6-client-integration/tasks.md#go-frontdoor-current-evidence>)，此处不复制状态表。

先使用独立合成安装／工作区／journal和当前构建CLI。开发配置为strict v2，仅以下五项；端口仅作示例，改为本次明确可用且不同的两个canonical回环端口，不能重用unknown持有者：

```json
{"version":2,"connectionConfig":"E:/synthetic/native.json","journalRoot":"E:/synthetic/journal","publicOrigin":"http://127.0.0.1:43140","sourceOrigin":"http://127.0.0.1:43141"}
```

```powershell
# Host侧；两个路径均替换为当前构建／本次合成输入的绝对路径。
& '<current-aboard-client.exe>' workbench-dev --config '<absolute-development-config.json>'
# 另一个终端进入Workbench根，用该项目固定版本工具；不是在Host根执行。
pnpm dev --public-origin http://127.0.0.1:43140 --source-origin http://127.0.0.1:43141
```

Go实际绑定后单次向可信交互输出`localWebGoReady`，字段仅`event`、`url`、`sourceOrigin`、`pairingCode`。浏览器打开其Go `url`，配对码仅在UI输入，不进URL、环境、普通日志或材料；旧v1／`apiOrigin`不是当前产品fallback。不要把Host bearer、connection配置或journal内容交给Vite。来源只监听声明的source地址并校验内部角色；浏览器不直接打开来源地址，不用CORS／转发头伪装业务。

日常CSS／叶UI用HMR；bootstrap／桥／权限核心变化整页reload并重新boot，不能自动confirm／clear／重发。开发watch只保源码／scripts与必要根配置，不遍历日志／交付树，不关闭真正HMR；cache／临时输出与profile按实际持有者隔离，不删旧cache／kill／重Close unknown。退出当前客户端后，资产来源按其正常终止协议独立结束；Go请求结束、WS copy、Vite逻辑停止和进程Wait／EOF各自判定，不以一个结果代其它尾。

App／模块图或生产输入改变后，生产包须独占新目录并通过原资产／来源／Expected与实际验收；不能拿开发HMR通过或旧包签名替代，也不执行交付包内脚本。

### Go源码自动构建候选（显式合成开发；不自动重启）

公开入口当前提供**build-only安全降级**。私有组合已通过真实Go变更重建／正常重启，但新配对与联合证据未闭，尚未开放为用户功能。只在独立合成开发使用：按现有固定版本／全新输出目录要求运行`tools/build-launcher.ps1 -SyntheticDevelopmentWatch`，必须显式给出Host `.data`内、experience home外的独立合成`-SourceRoot`，源目录及普通`package.json`须已存在；不再隐式选择兄弟Workbench，不安装或复制source。`-HomeBase`在此模式表示`.data/experience`内父目录，脚本为runtime选取全新`synthetic-build-only-*`子目录，并拒绝已占用候选及祖先reparse；两origin须为不同的规范`http://127.0.0.1:<非默认端口>`。新runtime仍只写入`developmentWatch: "synthetic-build-only-v1"`。原参数、普通模式和恢复入口保持；[本次入口差集](<../specs/003-m6-client-integration/research.md#us11-public-admission-handoff-20261116>)区分输入保护、runtime组件准入和未验公开GUI。默认runtime、普通模式与恢复入口不启用监听；旧启动器及旧静态产物不会自动更新。构建脚本不启动产品，本轮也未运行GUI／浏览器联合验收。

启动该新launcher并明确选择开发模式、由其持有ready运行后，监听仅限Host的`cmd/aboard-host/**/*.go`、`cmd/aboard-client/**/*.go`、`tools/experience/**/*.go`、`internal/**/*.go`（排除`*_test.go`），及`go.mod`、`go.sum`、`tools/compat/libc-windows-flush.json`。400ms静默合并、最长2s burst；500ms轮询之外的扫描与编译耗时不作实时保证。不遍历Workbench／日志／交付／journal／specs／skills／输出；launcher源码或`tools/go.ps1`／`tools/compat/prepare-module.ps1`变化会锁存暂停，须人工复核并重启launcher，不自动执行改过的runner。

只用已存在且核验的固定工具链／兼容cache，经`tools/go.ps1`分别构建Host、client、helper到`.data/launcher-generations/generation-*`全新目录；缺失／digest不符、输入漂移或构建失败不下载、修复、停止或重试。`build-manifest.json`只记录候选构建，不是启动许可；不改旧pin、不激活新产物、不自动Stop／Start。GUI只给脱敏generation与人工下一步；需由原owner正常停止，沿既有固定产物构建／认证／启动流程继续，不能把候选路径直接交给旧helper。编译中关闭窗口须等待原编译进程结束，不强杀。

实际结果及未闭门见[US11原任务](<../specs/003-m6-client-integration/tasks.md#development-source-restart>)，不以本段说明代替验收。

## Bruno 离线接入约定

[Bruno 开源版离线约定与原证据](<../tools/bruno/README.md>)：Host OpenAPI 是唯一接口结构来源，Bruno 仅作离线派生消费者，Workbench 只引用、不复制协议。2026-10-29已完成真实离线导入，但**保真门失败，仅保留浏览候选**；未运行集合或连接 Host，不等于可执行集合、业务接通或验收。版本、失真及未验能力沿原 owner 核对，本入口不复制进度表；真实请求准入仍只认[唯一授权](<../.specify/memory/authorization.md>)。

## 文档维护静态检查

维护规则见[仓库规则](<../AGENTS.md#spec-kit-文档维护规则>)，阶段授权仍只见[唯一授权](<../.specify/memory/authorization.md>)。本项目自有[检查器](<../tools/check_docs.py>)与[合成测试](<../tools/test_check_docs.py>)只需已有Python 3.9+和Git；不下载工具、不依赖PyYAML、不启动Host/native/browser。检查器只读，不改文件/任务/locator/授权，不调用Spec Kit生成脚本；测试只在本仓ignored诊断目录写合成Git fixture，使用进程级提交身份，不改全局Git配置。

**先选入口**：文档维护闭环通常使用下方[集中入口](<#复验与集中执行>)，每次执行全域结构检查，并按工具输入差集选择合成回归；下列单项命令用于分别诊断或重现失败，不要求在集中入口之外再重复运行同一组检查。检查范围、基线、频率及失败处理仍按本节原约定。

```powershell
# 从本仓根运行；默认base=HEAD，实际基线应明确记录。
python -B tools/check_docs.py
python -B tools/test_check_docs.py
# 跨提交维护时应使用实际开始前的提交；无效base硬失败，不降级。
python -B tools/check_docs.py --base <baseline-commit>
# 局部诊断：只核这些源文档，不声称完成全仓或其他源反向引用检查。
python -B tools/check_docs.py --files README.md AGENTS.md
```

校验取证范围遵循[仓库规则](<../AGENTS.md>)的一次明确基线、受影响文件及必要保护项；不再将历史临时全仓快照作为默认校验入口，不因无关SHA变化要求停工、回滚或全套重验。下述全域Markdown结构扫描不是全仓内容指纹检查，仍须执行；不取消locator、生成文件、合成fixture只读性或固定依赖/产品输入各自的必要校验。

默认检查 Git tracked 及未忽略 untracked 中的根 README/AGENTS、docs/specs 树 Markdown，另显式包含宪章与项目授权页；不递归本机日志、`.git`、缓存、依赖、交付包、archive/experiments 等冻结输出。历史保留的受维护 plan/research 仍是输入；不扫描或验证其绝对机器路径证据。输出列出 scope、base 和文件；exit 0 仅表示所选结构检查无硬失败，exit 1 表示结构回归，exit 2 表示参数／输入／Git 失败。`WARN` 是同 base 已存在的结构债务；`UNVERIFIED` 是越界／不支持目标，不能解读为链接有效；`REVIEW` 是任务差异的语义审阅输入，不是结构错误或验收结论。本地通过不证明远端 CI 已执行。

**任务更新边界**：统一检查不再设置 maintenance／progress／development 模式或调用者审阅声明。对 tasks.md 的可见复选框行，按有序序列输出全部增删／修改／重排前后行及行序号为 REVIEW，包含匿名、重复行与纯状态变化；`task_difference_rows` 仅是差异记录数。任务行字节不同本身不阻断结构检查，但原定义编号丢失／重复、真实断链、必需 owner 或冻结证据违规仍报 ERROR。全域检查拒绝候选 ignore 隐藏 Git 已知任务源，不以隐藏输入跳过审阅。

任务变化仍须按[原 owner 审阅](<#任务正文的人工复核>)核原批准、全部差异、承诺、证据与未闭门。结构通过不授予任务写权限，不证明语义、授权或完成；纯维护不擅改进度，真实进度不为检查回退。历史检查失败保留原结果，不以本次新契约重签旧结果；不新增审阅登记表、声明参数或另一套审批门。

受支持子集：普通inline/reference链接、图片引用、空格/中文/URL转义路径、ATX标题和同文档/跨文档fragment、显式HTML id/name；忽略围栏/缩进/inline代码及HTML注释。检查相对目标存在、Markdown fragment、新重复标题/anchor、原定义 US/FR/SC/T/V/G 编号及唯一性；默认全域还能发现未改源文档指向被删目标的回归。只把spec/复选框tasks/明确验证标题或场景/门定义表当定义，不把正文引用或导航表当重复定义。任务定义中的裸 `T` 编号须后接空白或行尾；`T018/H02`、`T018/V014` 等复合切片引用不重复定义原任务，其可见复选框行变化仍完整列为 REVIEW。

这是有界静态子集，不是完整CommonMark/渲染器：不承诺Setext、复杂嵌套括号/多行链接、HTML href、所有Unicode标点slug或未定义shortcut-reference的完整解析；显式未定义full/collapsed reference报`UNVERIFIED`，GitHub源文件`#L…`行号也只报未核验而不假验行数。HTTP/绝对/跨仓/冻结目标只列未核验且不访问；符号链接/越界不能逃出根目录。旧标题／显式anchor不因存在于基线而永久保留，未被当前导航或结构契约要求的旧入口可删除，不恢复兼容壳／空alias。当前链接须同步指向真实owner／fragment；未改源指向被删文件／fragment仍报错，原有历史债务政策不变。编号、档案记录主键／冻结正文／元数据仍机器保护，任务语义与必要带日期历史按原职责审阅；静态绿灯不能证明用户价值、追踪语义、授权、真实联合、发行或业务验收。本仓原[规格质量checklist](<../specs/001-host-workspace-foundation/checklists/requirements.md>)、只读一致性analysis及实际受影响业务门仍各按原职责执行。

### 复验与集中执行

先按[仓规的复验差集原定义](<../AGENTS.md#复验差集与证据复用>)，在实际功能的原plan/tasks或本次变更说明记录影响与复用依据；不在手册另立一套格式。执行时先核真实DTO、CLI参数与页面选择器，再用已有参数化fixture/driver做最小闭环；不为每轮派单复制等价脚本，不把日志汇总升级为第二进度或证据owner。

同一修复闭环内集中回填原owner，工具/文档输入稳定后集中收尾一次；检查期间不改这些输入。文档全域静态检查和本轮选中的合成测试可作为独立进程并行：前者只读，各合成套件用独立ignored临时Git fixture；日志分离，任一失败不短路其他项，也不聚合成假通过。并行不是资源共享许可：同root的Go命令受prepare.lock与兼容快照约束，保持原runner串行；同一浏览器/profile、数据库/工作区、端口、生命周期/排空及unknown根对象不得并行复用或清理求已知。业务门只有证明独立输入、资源及退出边界后才另行并行，本地文档入口不调度它们。

**稳定fixture与契约预检**：在原测试/helper中参数化真实差异，复用既有合成根与清理链；新增场景不得借用旧unknown根。按本轮风险选取下列廉价检查，不机械新增全套门：

| 预检对象 | 原入口中应核实的事实 |
| --- | --- |
| 调用契约与oracle | 从当前权威DTO/协议、CLI解析和页面实现核类型、必填字段、参数、selector及能力语义；预期revision/receipt等由明确初态和操作序列推出，不照抄旧值，也不以实际输出反写期望。跨组件用同一权威契约，独立expected仍保持独立 |
| fixture与父集合 | cwd与显式功能、合成根/资源归属、所选父非空且与目标精确相符、必要环境/产物可达；无竞争与资源已归还按原owner回执判断，不以空进程列表代归还。预检不得启动昂贵actual、修改产品或自动修复/清理unknown |
| 生命周期与负例 | 区分借用/拥有资源、请求返回与producer实际结束、正常尾与失败清理；已有负例及断言强度保留。成功预检只证明输入可执行，不签业务可见、物理输入、排空或cold；无法廉价验证的事实仍交原真实门 |

**首失败门反馈**：按当前tasks和原证据找到第一个尚未证明的真实门；此前组件绿不代它通过，旧失败也不覆盖后来增量。每个新增诊断先说明区分的两个假设及结果分别怎样改变下一动作；预检失败先修fixture/调用契约，实际失败先判需求、技术假设或实现缺陷，再回同一最小真实闭环。没有相关输入或可判别观测变化不重复actual，不为成功增加等待/容量、弱化断言或启动另一批组件绿；有授权内的技术修正则按原plan/tasks和既有分析门同步，不新建决策/证据体系。

**并行交接与文档同步**：协作边界只遵循[现行五条规则的原定义](<../.specify/memory/authorization.md#parallel-development-coordination-20261105>)；本节补充交付材料与实际操作，不复制另一套协作准入条件。交付说明实际改动与输入、必要命令及原exit、产品/观察器各结论、最后已证门/未验项和仍占用/unknown对象；材料生成、转发、实际接收与资源归还分别陈述，不冒签未发生的接收或归还，不因等待接收阻塞无关工作。按实际delta复用证据、合并重叠验证，在同一闭环同步原tasks、必要plan及受影响说明；实现、工具测试、文档、远端CI和产品验收分开陈述，工具CLI变化仍核对应命令示例。不另建manifest、进度owner或全仓指纹，必要字节契约仍核验；不为交接中断在途作业或补跑无关祖先，既定检查及产品安全门保持。

**每轮文档收尾**

1. 将原始运行日志、命令输出、诊断、逐轮回执和临时取证脚本保存在本仓 Git 忽略的 `.data/logs/`，按需用子目录区分批次。
2. 按[目录规范的回填条件](<../specs/AGENTS.md#每轮写入与收尾>)在原职责文档更新实际变化。在原 tasks 当前摘要集中记录续做所需结论及证据定位；涉及任务整行的变化按[原任务复核](<#任务正文的人工复核>)核对。
3. 沿既有路径移交跨仓必需原件，在原职责文档中记录交付版本或指纹、取回方式和实际接收结果。接收方尚未确认时，如实记录接收状态。
4. 按现有归档规则处理已失效且须保留的过程，运行[全域文档检查及适用回归](<#文档维护静态检查>)，保留基线、原始结果和未验项。

**收尾记录示例**（合成）：更新原 tasks 当前摘要为「候选 r2 已通过本仓静态检查；上一代实际结果仍 unknown，原回执保留；下一门为接收方按 r2 指纹独立核对，尚未收到确认；本机原输出见 `.data/logs/feature-check-r2/`」。实际移交时在原交接处填写可取回的交付位置、精确指纹与实收结果，执行明细留原日志目录。

**按影响选择回归**：依[本轮明确批准](<../.specify/memory/authorization.md#proportionate-build-and-doc-checks-20261105>)，每个文档闭环仍执行全域结构检查。检查器／其测试、维护工具／其测试、集中入口／其测试有变化时运行检查器合成回归；CI helper／其测试或workflow变化时另外运行CI合成回归。集中入口只对上述明确输入，相对同一显式base核当前tracked差分与未忽略untracked，不用缓存命中免验；无法取得差分硬失败。纯文档且工具输入未变时不重复测试未变工具，不新增业务回归；调用者可用`--checker-tests`／`--ci-tests`强制。维护工具、编排等本次实际修改的对象仍另测其自身专用套件，不以入口自动选择替代影响分析。

复用[集中入口](<../tools/validate_docs.py>)，不每轮生成取证／编排脚本；其[合成测试](<../tools/test_validate_docs.py>)只用假子命令核编排，不调用真实产品或重复整套文档测试。入口要求显式 base，启动时解析一次 commit 后传给同一全域结构检查；不选模式、不读取审阅声明、无失败 fallback。合成套件按工具输入差集选择并记录原因；`--parallel` 仅并行选中的隔离进程，`--checker-tests`／`--ci-tests` 可分别强制对应套件。无局部筛源或业务调度，原单项入口仍可独立诊断。

```powershell
python -B tools/validate_docs.py --base <baseline-commit> --parallel
# 工具输入变化时自动选择对应合成套件；以下参数用于显式强制，不是每轮默认命令。
python -B tools/validate_docs.py --base <baseline-commit> --parallel --checker-tests
python -B tools/validate_docs.py --base <baseline-commit> --parallel --ci-tests
# 只在集中入口/其测试受影响时复验编排契约，不新增每轮文档门。
python -B tools/test_validate_docs.py
```

每轮自动建立唯一且确认ignored、无重解析的`.data/logs/docs-validation/run-*`目录，各子项原始合并stdout/stderr分开保存；results.json记录命令、同base、工具输入差集／选测原因、耗时和原returncode／归一exit，不采集全仓指纹、不代tasks/授权。静态失败仍收集测试结果；退出码仅全完成且全0才为0，启动/日志基础设施失败为2，其余取固定命令顺序首个非0，保留各项原码。取消不算通过、不自动重试或删除证据；输出不冒称远端CI/业务验收。

检查器的解析/文本缓存仅存于单次audit的两个snapshot，不持久化、不跨编辑复用；批量Git只读本轮受维护源文档及合法相对链接的忽略状态，不读全仓blob。边界先筛除，越界/重解析仍为UNVERIFIED，NUL路径及真实Git输入/协议失败为exit 2；不吞批量基础设施错误求绿。结构 findings 和完整任务差异的输出顺序及未改源的反向引用检查保留，新增回归核对逐项结果、调用次数和跨轮失效，而不以不稳定墙钟阈值判通过。

### 文档静态检查CI

[GitHub Actions配置](<../.github/workflows/docs-check.yml>)保留普通`pull_request`、`push`与`workflow_dispatch`，没有路径过滤：未改源文档指向被删目标也须检查。只给`contents: read`，不取用户secret、不调用审阅／权限API，不保留checkout凭据；不使用`pull_request_target`、审阅摘要或双checkout放行链。沿用`actions/checkout@v4.2.2`、`actions/setup-python@v5.6.0`、`ubuntu-24.04`、Python `3.12`；本地配置和合成不证明远端Actions或服务端强制已生效。

[只读CI helper](<../tools/check_docs_ci.py>)从标准`GITHUB_EVENT_NAME`／`GITHUB_EVENT_PATH`读取事件JSON，本地可显式传`--event-name`／`--event-path`。始终全域检查工具所在Git checkout，不接受环境变量指定另一仓：

| 事件 | 唯一基线 | 实际受检内容 |
| --- | --- | --- |
| `pull_request` | `pull_request.base.sha` | checkout后的实际HEAD；不以PR head代替base |
| `push` | `before` | checkout后的实际HEAD；不以HEAD或父提交回退 |
| `workflow_dispatch` | 必填`inputs.base_sha`，完整40位commit SHA | 所选ref checkout后的实际HEAD |

缺失、全零、无效、对象不可用、非commit或等于实际HEAD的base均exit 2；helper不fetch、不修复、不回退。首次新分支push的零before仍失败，须采用PR或给出合法明确基线的手动诊断；不能换base掩盖任务差异。日志保留 event、实际 HEAD、base、全域 scope、命令与原退出码。

所有事件均调用同一个全域结构检查；候选 ignore 隐藏 Git 已知任务源即硬失败，任务差异作为 REVIEW 完整输出。事件和手动 dispatch 不接受模式或审阅声明，不提供失败回退；人工语义审阅和业务批准按原职责执行，不由事件参数推断。

审计后各专用合成步骤仍独立保留`!cancelled()`与真实退出码，静态失败不短路测试，不使用`continue-on-error`；另保Windows元数据回归job。仅用Git／Python标准库，不安装Go／pnpm、不运行业务build或Host／native／browser。日志只留job工作区ignored目录，不上传事件或凭据；取消／基础设施失败不算通过。

### 任务正文的人工复核

按[本次简化批准](<../.specify/memory/authorization.md#docs-structural-check-simplification-20261106>)，任务语义审阅与结构检查分开，不新增自动审批平台、审阅登记表或专门放行链：

1. **核完整实际差异**：由原职责维护者核同一 base 下全部有序任务前后行（含状态、正文、增删、重排、重复／匿名任务），对照原批准、有效承诺、真实证据和未闭门；可复用仍有效的既有复核，不要求逐任务重新审批。维护导航不擅改进度，已授权进度不回退求绿。
2. **结构只判结构**：运行同一全域入口；REVIEW 供审阅，不作为错误或语义通过。原编号、真实链接、必需 owner、冻结档案与输入边界违规仍失败；不加声明参数、不另跑等价模式、不换 base／筛源／加白名单。旧失败与本次结构结果分别陈述，不改签历史。
3. **产品门不减**：身份／scope、默认不重发、唯一正式效果、receipt、unknown、Q 守恒、真实排空、规定次数、最终组合／内部使用权／人验保持原门。此次仅调整本地规则与工具，不部署远端保护、不授予业务操作或提交权限。

**历史记录（文档静态检查CI接入阶段）**：本机CI helper合成测试23/23通过（Windows Python 3.12.14），仅证明该次本机合成基线与退出码路径，不证明Ubuntu或远端Actions。当时未推送、改远端设置或启用分支保护、必需检查、push hook；保留003/T018相对HEAD的原维护失败，未改业务任务或换base。阶段提交授权见[原记录](<../.specify/memory/authorization.md>)，不构成当前提交许可；实际提交状态以Git为准。


## specs 维护工具操作手册

本页只说明工具怎么用，不是第二套目录、规划或验收标准。目录与拆分规则以[唯一规范](<../specs/AGENTS.md>)为准；权限仍以[唯一授权页](<../.specify/memory/authorization.md>)为准；文档验证沿[既有入口](<#文档维护静态检查>)。下面命令从仓库根目录执行，不修改官方 Spec Kit 技能、模板、脚本或活动 locator。

普通需求、设计、任务导航或文字维护不需要运行本工具，也不要求先通读本手册。只有实际执行接纳、迁移或元数据恢复时，才按下表选操作并读取相应步骤及[发布/故障处理](<#4-结果部分失败与恢复>)；仅预览也须核所选后端的支持边界。本页集中维护操作步骤，目录规范保留授权、原文与权限保护等必须始终成立的约束。

## 1. 选择正确操作

| 需求 | 操作 |
| --- | --- |
| 检查结构、链接、编号及展示完整任务差异 | 运行原检查器；不会自动修复 |
| 接纳已经存在的旧档案 | `maintain_specs.py adopt`；只包裹现有原文，不证明此前迁移真实性 |
| 将明确选段迁到历史或现行设计细节 | `maintain_specs.py move --recipe ...`；先预览，后绑定精确版本 Apply |
| 更新业务任务结果、批准或需求 | 本工具不负责，按原授权、原任务和真实证据执行 |

检查 CLI：

```powershell
python -B tools/maintain_specs.py --help
python -B tools/maintain_specs.py adopt --help
python -B tools/maintain_specs.py move --help
```

## 2. 接纳已有档案

`adopt` 识别明确的原有归档单元，在外侧加入元数据和原文 marker；保留原目录、日期、来源说明、SHA、正文和相对链接。默认只预览，连诊断目录都不写。若需保存预览，可由调用者将 stdout 写入 ignored 诊断目录。

```powershell
python -B tools/maintain_specs.py adopt --archive specs/002-resource-object-commit/archive.md --archived 2026-11-04
```

若当前入口不是默认 `plan.md#design-guide`，须明确指定，例如：

```powershell
python -B tools/maintain_specs.py adopt --archive specs/005-m5-minimal-run/archive.md --current 'tasks.md#当前范围与执行入口' --archived 2026-11-04
```

非标准外层单元标题须用可重复的 `--unit-heading 'id=精确H2标题'` 指定。原文含嵌入的 H2/anchor 时，须核对整份原索引，再按顺序用重复的 `--boundary-id '<外层单元id>'` 显式列齐全部外层边界；遗漏、乱序、重复或误把内文标题当边界均拒绝，不能为消除报错把每个嵌入标题都加成新档案。Apply 必须带同一份名单。预览列出接纳单元、版本、保护结果及完整 diff。审阅后，以同一组选项和预览中的 `preview_sha256` 执行：

```powershell
python -B tools/maintain_specs.py adopt --archive specs/002-resource-object-commit/archive.md --archived 2026-11-04 --apply --expected-sha256 '<preview_sha256>'
```

整份预览摘要同时绑定输入文件版本、元数据及选项；任何相关输入发生变化都须重新预览，不能直接套旧摘要。已经接纳且不需变化时返回 `unchanged`。

## 3. 用 recipe 明确选段

将 recipe 保存到本轮 ignored 诊断目录；不要提交运行产物或冻结真实秘密。以下是示例，不是可直接套用的任务，也不创造缺少的功能文件：

```json
{
  "source": "specs/123-example/plan.md",
  "destination": "specs/123-example/design/recovery.md",
  "start": "### Recovery detail\n",
  "end": "## Dependencies\n",
  "id": "recovery-detail",
  "kind": "design",
  "reason": "仍现行且边界独立的恢复细节，从根plan拆分",
  "current": "plan.md#design-guide",
  "summary": "保留关键约束、失败/unknown行为及验证边界的现行概要。",
  "archived": "2026-11-04"
}
```

- `source`、`destination` 是仓库相对路径，同属一个功能。`kind=design` 目的为新的 `design/<主题>.md`；`kind=archive` 目的只能是同级 `archive.md`。
- `start`、`end` 是各自唯一、从行首开始的字面边界，包含 start、不包含 end。不存在、重复、跨编号定义/复选框、越界或引用不自足均应先纠正选段。
- `id` 是稳定 ASCII 标识。`reason` 说明本次结构变化，`current` 是同功能现行 owner 的真实 fragment；`summary` 是留在原位置的短说明，不能撤销仍有效义务。
- `archived` 可显式固定日期，避免跨日期预览漂移；它不把现行 design 变成历史。
- 工具保留原位置全部标题/anchor，并给目的精确链接；design 的 owner 回指原 plan 章节。根 plan 必须继续能独立说明当前方案，不能仅剩链接。
- 相对链接按支持的 Markdown 子集重定位，预览明确列出 `link_edits`；绝对路径、URL 与代码内容不改。无法可靠处理的相对 HTML 链接或外部 reference 定义应拒绝，不静默猜测。

```powershell
python -B tools/maintain_specs.py move --recipe .data/logs/specs-maintenance/recipe.json
```

审阅整份 diff、单元/相对链接变化及保护结果。预览的 `apply_supported` 与 `apply_blockers` 是发布能力结论，并纳入整份摘要；`dry-run` 成功只证明预览完成。只有 `apply_supported: true` 才将整份摘要、source/destination 原字节摘要代入：

```powershell
python -B tools/maintain_specs.py move --recipe .data/logs/specs-maintenance/recipe.json --apply --expected-sha256 '<preview_sha256>' --expected-source-sha256 '<source原文件SHA256>' --expected-destination-sha256 '<destination原文件SHA256或absent>'
```

同一源文件多次操作必须串行，每次都基于前一次实际结果重新预览。不得复用第一份源版本并行覆盖。

## 4. 结果、部分失败与恢复

- 退出码 `0`：`dry-run`、`applied` 或 `unchanged`；`1`：Apply 失败或部分完成；`2`：参数、格式、前置、平台能力或版本拒绝。`apply_supported: false` 的预览仍可退出 `0`，真正 Apply 则在任何备份、receipt、目录或目标写入前以 `rejected` / `2` 拒绝；不能只看退出码推断可应用或业务通过。
- Apply 在 `.data/logs/specs-maintenance/<运行id>/` 保留原文件字节及 `receipt.json`。receipt 记录预览、各文件 before/after、实际结果、元数据与临时文件；按实际结果调查，不先清理现场。
- 先写目的，再替换来源；单文件原子发布不等于跨文件事务，也没有操作系统级 CAS。版本复核后仍可能存在竞争窗口，必须对本次 source/destination 文件保持单写；这不是对无关文件或整个会话的排他授权。
- **默认 Windows 后端仍拒绝既有文件替换**，不会自动切换发布 API。`unchanged` 与新文件纯创建不是 move 的替代，因为 move 还会改来源。显式窄域 staged-rename 的命令与限制见下节；POSIX 仍按原 mode/owner/xattr 条件判定，不宣称已在本机完成 Linux 运行验证。
- Windows 的 `ReplaceFileW` 名称或最终安全描述符相等不构成保留权限的证明：它可能重建继承 ACE；替换后再回写原 DACL，即使最终原样，也可能已出现读取权限扩大的中间窗口。未能在发布前证明支持的安全描述符必须拒绝，不能屏蔽控制位、自动修 ACL 或以“当前有效权限相同”放过继承语义变化。命名流、只读、重解析、无法检查的元数据或替换失败同样停止；其他平台也不悄悄丢 ACL/扩展属性。
- 发生 `failed-or-partial` 后先读 receipt 并复核实际文件；不盲目重跑、不自动回滚覆盖并发工作。receipt 的“字节已观察到应用”不等于元数据通过，原失败不得事后改签成功。只在明确当前状态和版本后处理剩余差集；环境或元数据保留能力不足时如实停止，先取得必要的环境/约束决定，不把目录整理授权扩大为修改权限继承规则。

### 显式 Windows staged-rename

权限准备只限新空 temp，不修改原目标或父 ACL，不启特权；不得规范化原 DACL、屏蔽继承控制位或在正文发布后修权限。ignored 位置本身不构成受保护存储，原文、receipt 及完整 diff 都须按下述支持域保存。

只有当前用户非 impersonation、本次 source/destination 文件保持单写、同目录及父目录 ACL/namespace 不被并发改写时，才可在 adopt 或 move 的**预览与 Apply 两次命令都显式添加** `--publisher windows-staged-rename`。backend、新目的 source 安全描述符来源及实际执行的三个模块（维护器、结构解析器、发布器）版本均纳入整份预览 SHA，不能拿默认后端或旧实现摘要应用；执行中直接代码输入漂移也会停止，不扩为全仓指纹。

```powershell
python -B tools/maintain_specs.py adopt --archive specs/003-m6-client-integration/archive.md --archived 2026-11-04 --publisher windows-staged-rename
# 审阅该次完整预览；其余 --current/--boundary-id/--unit-heading 必须与 Apply 一致
python -B tools/maintain_specs.py adopt --archive specs/003-m6-client-integration/archive.md --archived 2026-11-04 --publisher windows-staged-rename --apply --expected-sha256 '<该次preview_sha256>'
```

`apply_supported: true` 在此仅指已知条件可进入运行时准备，**不证明实际空 temp 一定符合**。已知 ADS、只读、unsupported attrs/control、版本或 backend 冲突仍在任何备份/目录/temp 前拒绝。实际执行先创建并核对当前 TokenUser 为真正 Owner、protected 单用户 DACL 的新操作目录，再保存原文/receipt；POSIX 操作目录为0700。stdout 含完整 diff，重定向位置也必须由调用者保护，ignored 本身不是 ACL 保证。

所有 changed outputs 的空同目录 temp 先按 source/原目的完整 OWNER/GROUP/有序DACL/control/mode/ARCHIVE/无命名流基线核对；初始相等不设置；精确0x8004仅在**新空 temp**尝试 DACL-only 准备，0x8404仅在**新空 temp**按源 DACL 用 `SetNamedSecurityInfoW` 重算继承。两者随后都重新逐字节核完整描述符；父 ACL 较宽、Owner/Group差异或任何仍不符都保持零正文并停止，不能把“API返回成功”当权限相等。全部空 temp 门通过才写正文、Flush、关自身句柄、`MoveFileExW(9)`；不调用原目标 SetFileSecurity，不用 ReplaceFileW，不事后修权限。不存在的设计目的也沿绑定 source 元数据，不沿宽父目录放过。

未知准备失败可能留下新目录/空 temp/备份/受保护诊断，返回 `failed-or-partial` / `1`，不是无副作用 `rejected` / `2`。正文与元数据的发布后核验仍保持，首次原错误与 CloseHandle 等清理错误分别记录。支持边界仅为已声明字段及这些检查点：不保 SACL/时间戳，不保证任意外部句柄、恶意并发、跨文件事务或崩溃一致性。旧失败 receipt 不改签，新机制不能追认旧 partial 成功。若实际文件不属于支持域，仍停止，不扩大为权限继承修复。

### 原快照的精确元数据恢复（须独立批准）

这不是普通目录整理的自动步骤。只有[唯一授权](<../.specify/memory/authorization.md>)明确批准了目标、原快照及“当前正文不变”的边界，才可使用 `restore-metadata`。当前只接受同功能 `archive.md` 和 ignored 操作目录内的原失败 receipt/同目录原备份；普通源文件、任意外部 JSON 或宽权限修复均不属于此入口。

```powershell
python -B tools/maintain_specs.py restore-metadata --path specs/003-m6-client-integration/archive.md --receipt '.data/logs/specs-maintenance/<原运行id>/receipt.json' --publisher windows-staged-rename
# 审阅本次完整预览，包括当前/目标物理元数据及引用来源；不能复用旧迁移摘要
python -B tools/maintain_specs.py restore-metadata --path specs/003-m6-client-integration/archive.md --receipt '.data/logs/specs-maintenance/<原运行id>/receipt.json' --publisher windows-staged-rename --apply --expected-sha256 '<本次preview_sha256>' --expected-current-sha256 '<当前正文原字节SHA256>'
```

- 纯元数据变化可以同时出现 `content_changed: false`、`metadata_changed: true`、`changed: true`；正文 before/after SHA 相同不是无操作。默认后端仍拒绝有变化的恢复，不能因是恢复就自动切换 API。
- 预览绑定当前正文/当前实际元数据、精确恢复目标、原 receipt/backup 字节和三个实现版本。原 preview 摘要自洽、before 元数据一致及备份 SHA 均需核对；这些结构核对不独立证明历史快照从未被修改，也不授予权限。
- 原备份只用于核实历史字节，不复制回目标。恢复仍先核新空 temp 的完整目标元数据，再写**当前正文**并重命名；不调用原目标 ACL setter，不改父目录、不启用特权、不规范化原描述符。超出支持范围的 ACL/流/平台仍拒绝。
- 新 receipt 分别记录当前输入元数据、恢复目标、正文不变及目标元数据观察结果。正文相同的失败不能标为“已发布”；需结合 `metadata_recovery_observation`、`metadata_matches_restore_target` 与实际发布阶段判断。引用或实现漂移、未知结果照样失败并保留现场；原失败记录及其备份保持原样，后来恢复成功不改签旧失败。

## 5. 收尾验证

按[原维护约定](<#文档维护静态检查>)运行统一全域结构检查与按影响选择的合成测试。修改显式维护工具时另跑：

```powershell
python -B tools/test_maintain_specs.py
```

影响检查器/CI/helper 时还须按原约定执行 CI helper 合成测试。[原文档 CI](<../.github/workflows/docs-check.yml>)接入维护助手合成回归，并以独立 Windows job 覆盖其真实元数据 API；配置存在不等于远端已运行，各平台跳过项、失败与静态检查结果须分别报告。不得因已有混合业务 checkbox 差异改 base、切模式或过滤错误求绿。显式迁移之外的结构检查不冻结旧导航；执行迁移仍须核对原文、原编号／任务行、未退役 anchor、精确双向导航和当前义务；对 ignored/跨仓/机器路径证据的 `UNVERIFIED` 不等于已验或失效。纯目录维护不触发无依据的业务广回归。


## 项目文档的迁移与删并

最小骨架由[根规则](<../AGENTS.md#spec-kit-文档维护规则>)定义；先合并原 owner，再考虑新增文件。产品、开发方法、历史迁移观察不能各自维护一份当前状态。提案逐议题链接正式 spec/plan 与原批准；未承接的讨论不能因整理删除。

改变路径前先核实际 dirty 增量、普通反向引用、任务整行/档案 payload 及跨仓接收输入；只核本次必要输入，不建全仓指纹。按[轻量去壳批准](<../.specify/memory/authorization.md#lightweight-shell-retirement-20261105>)删除纯转引页和空 alias，不新增替代文件、快照、索引或 redirect；必要原文继续原位保存在既有同功能 archive，不把 dirty/untracked 假定已在 HEAD。`tools/maintain_specs.py` 仍只支持其原同功能 archive/design 计划，不把 `plan_move` 冒称任意硬切换或项目级发布接口。

不保留迁移来源、旧 alias 或任务链接的专用声明，不再解析其来源映射或提供退役／任务链接豁免。旧入口删除后由普通链接、必需 owner、原定义和已接纳档案保护继续检查，完整任务差异交原职责审阅；不以删 policy、换 base、加 allowlist 或改模式求绿。当前项目不留 `docs-compat`／`specs-compat` 转引壳。

任务链接 destination 也是任务整行的一部分；确需变更时按[任务正文人工复核](<#任务正文的人工复核>)核原批准、完整差异／承诺／证据；统一检查的 REVIEW 不自动代表批准或完成。维护工具严格比较任务整行、标题和 anchor，不接受迁移声明豁免。必要历史原文继续保真；原文件变化须重读、重生成预览并核最新版本。

v1→v2 原位表示使用 `archive_literal`／`decode_archive_literal` 的 canonical `text` 围栏（长于 payload 内最长 backtick，至少三），原 body 的 LF 内容与原两项 SHA 语义不变；单元身份/日期/失败/unknown/绝对证据均保留，只将真实记录主键留在围栏外。不是用 fence 隐藏检查：缺单元、改 body 后重算 hash、解码格式错误、少主键或当前断链均仍失败。旧 source/行号在字面原文中只是历史坐标，不再许诺当前 URL；未取得旧 `#L…` 精确版本就标未复原，不换当前同号行。v1 既有档案接纳仍保原格式，不能以此冒称已证明接纳前来源真实性。

`.specify/memory/authorization.md` 是唯一项目授权，旧001授权、旧handoff和旧Web设计路径退役；活动入链只指真实 owner／历史记录。接收工具绑定当前真实字节，不接受旧 alias 充数。候选 profile 为原25只移除 handoff 的精确24项，正式003 plan原已在集合；材料与候选回执仅接受新 v2，inventory/v1及原 completion/result 协议不机械升版，不保公开 legacy/fallback。外仓 producer 的新组合需其 owner 协调后新采样、新包、新 pins；不能重跑带固定旧目录的 dated driver 或重签旧包／失败来补完成。迁路径形成新输入组合，远端须实际接收后才可声明该分支完成，文档静态／合成通过不代该结论。

常规纯维护不擅改任务状态，链接迁移仍核全部差异与有效义务；历史解码 payload 保持冻结。现行 CI 执行同一结构检查，任务语义由原职责审阅；不增加逐任务人工审批、自动 fallback 或另一套规划／进度体系。
