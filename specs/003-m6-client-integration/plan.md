# 003 Plan — M6可信客户端集成与第二消费者

<a id="shared-development-preview"></a>
## US17 单入口共同开发预览

日常从根入口选择「开发模式」时，管理器从选定开发包核验原生程序，从 Host 旁的 `aboard-workbench` 读取前端。启动检查、Vite 和源码状态观察使用同一目录。读取相邻源码时，助手将 Host 下的 `.launcher-fixtures/local-workbench-cache` 传给 Vite 驱动，每次运行在其中创建独立的依赖缓存，工作台源码目录只需可读。Workbench 将本轮外置缓存依赖映射至 Client 支持的模块路径，并由 Vite 处理请求。源码缺失时在启动前提示。手动打开共同预览时指定预览包清单，管理器使用该包的独立 Home 和已接收输入。历史候选仍按其原清单复核。[Workbench 外置缓存设计](<../../../aboard-workbench/specs/001-workbench-m6-ui/plan.md#development-external-vite-cache>)

<a id="design-guide"></a>
<a id="ordinary-client-contract"></a>
## 1. 范围、权威与技术上下文

- 当前需求只由[003 spec](<spec.md>)承载；批准只由[001 authorization](<../../.specify/memory/authorization.md>)承载；已验范围、剩余门和下一动作只见[003 tasks](<tasks.md>)。本计划承载现行设计，不复制进度。
- Windows amd64、本机直连 NTFS、固定 Go1.27.2/SQLite 与已有依赖；普通浏览器仅声明实际验证的版本。浏览器→127.0.0.1 随机端口同源静态/有限 Web API→原 native Connection→Host 唯一公共业务协议/数据库。
- 不新增 BFF、常驻服务、业务库、第三 journal、依赖或第二状态 owner；Workbench直接相关写入仅沿已批准双仓和本轮003剩余范围，不改旧 bundle/Expected 或生成绑定，不改 locator、系统策略或发行权限。
- 只 serve 已初始化的指定安装/活 Host，坏配置或身份拒绝；普通／生产模式不自动 init/register/repair/restart/stop。US11仅在独立合成开发环境、launcher-owned generation及全部安全前提成立时允许其窄范围源码变更重启；native 可信配置决定目标，Web 不选择任意 Host、URL、文件或命令。
- 不再创建/附接专用浏览器、profile、CDP 或窗口，不证明物理输入、精确 native Document/BFCache 身份；这些旧机制不是失败 fallback。旧失败、阴性和 unknown 永久保持原证据含义。
- 普通应用保 Host 同 key 至多一次正式效果、当前身份/区/epoch、预览→明确确认→匹配 receipt、最小原 key 调查线索与默认自动重发0。已取消独立 UIproof/自动 ACK 使用前置、生命周期物理 POST 总数≤1、签名 cold 使用前置；不取消持久配额/既有 manifest/历史兼容或实际尾。
- 原有限内部范围的安全负例、正常 Q3、满额/持久失败零转发及真实组合义务保持；长期回收、物理满盘/额外复合故障专项和公开发行准备仍为原批准延期，不冒完成或无限可用保证。
- 独立文件/接口/运行资源可并行；同文件默认串行，分段须先定集成边界。prepare.lock、DB、Host、端口、profile 与排空链按实际对象协调；不设全仓审批/固定代理数/第二进度 owner，不把超时或会话结束当资源归还。

<a id="graphical-launcher"></a>
## US10轻量图形启动器（2026-11-08；获批后设计，运行状态只见tasks）

承接[已批规格](<spec.md#graphical-launcher>)和[唯一实施授权](<../../.specify/memory/authorization.md#003-graphical-launcher-implementation-20261108>)。上文不新增依赖／桌面载体的旧限制仅对本独立控制窗口及其必要固定UI依赖作已批窄例外；不内嵌Workbench、不更改正式业务、公共协议、数据库或journal。跨仓只按另行明确批准的[原HTML入口有界核实](<../../.specify/memory/authorization.md#003-launcher-development-html-repair-20261109>)与[开发依赖互操作修复](<../../.specify/memory/authorization.md#003-launcher-development-cjs-repair-20261109>)承接，不扩大其余原边界。

### 分层与生命周期接缝

- 新`cmd/aboard-launcher`为Wails v2.11.0薄窗口（MIT，Windows production构建使用desktop,production tags及windowsgui；WebView2缺失仅报错，不提供自动安装），静态嵌入本仓React／TypeScript／Tailwind与真正shadcn/ui Base UI组件；不引入Next或第二常驻Web服务。Go原生绑定只暴露Start(有限mode)、Stop、Snapshot、OpenWorkbench、Theme偏好与正常关闭决定，不接受路径、URL或shell。精确依赖入本仓go.mod／go.sum与专用前端lock，固定Go仍走原runner及兼容输入；不安装系统组件。Windows WebView2是启动前置，普通模式运行不需要Node／pnpm。
- 原`tools/experience`保留安装、登记、trusted config、managed hashes、原key、恢复与Host／客户端owner；普通CLI的doRun签名／默认行为保持，扩展受信控制模式与开发选项。GUI只启动明确新构建helper并通过私有继承stdio发送一次有限stop命令，接收白名单状态事件；原helper直接首次交付系统浏览器，能力URL及原生秘密从不经过GUI。控制通道断开不被解释为清洁结束。
- helper保留自有独立隐藏console；普通客户端同console，Host独立console。控制stop沿原客户端真实控制台中断，不调用另一个Connection.End、不强杀。核本轮原PID／image／出生时间及console成员，仅一次请求；GUI不开自己第二套session。启动中stop只记本轮意图，等待已开始的init／bootstrap实际返回再正常结束，不中断accepted操作。客户端／桥物理known后才正常结束Host；session未确认、首次Wait／EOF缺失分别保留failed／unknown，不把“进程已死”当业务已确认。
- 开发复用原workbench-dev及localWebGoReady；原事件解析器显式承接该ready。固定两个不同canonical127.0.0.1 origin，无端口抢占。Vite由helper启动本仓Node小适配器，按原构造返回的`{server, publicOrigin, sourceOrigin}`取同一server，不新建HTML或业务owner；跨仓仅限上列明确批准的原入口修复。Node原stdout仅白名单ready／closed，stdin stop调用原server.close，等待原首次Close／Wait／EOF，不使用Windows强杀或把stdio取消当退出。源码版本／Node／路径／端口前置核对；source退出失败不自动重启或假称整体停止。开发独立home，普通固定包完全不变；HMR实测只用本仓合成源码副本，位置不得命中原`**/.data/**`拒绝规则，也不放入HMR忽略的node_modules，不为副本放宽文件安全门。原显式预构建保`noDiscovery`与固定版本，仅按实际Base UI图声明两条精确nested shim依赖；静态图link不代浏览器mount／HMR。
- source的原进程一经Start即登记本次ownership与持久running；ready失败或启动中stop仍由同一原指针、一次close及原Wait／双EOF决定首尾，不丢失部分取得的资源。GUI持有自己的stdout／stderr管道，唯一原cmd.Wait独立观测物理退出；串行读出已缓冲终态后再判断自然双EOF，空管道不等于EOF、继承writer不以超时或强关制造结束。未知阶段只输出有限安全原因，不透传原错误／流；实际控制台归属未确认即不发送中断，不以重复请求求绿。
- GUI进程锁与原home run.lock分别防第二窗口／第二运行；状态由真实阶段／ready／原结束事实派生，至少stopped、starting、ready、stopping、failed、unknown。主操作按是否仍持资源决定，failed不等于可新开；停止至多一次，unknown保留原因与调查下一步。clean URL仅可信Go验证后再打开，首次材料失败不重发；浏览器不是受管组件。关窗口有取消／正常停止后关闭，unknown不自动关闭；OS硬关闭仍用原显式恢复，不清标记。unknown中仅当helper原样报出「上次运行结束未确认」这一既有stage时，GUI才暴露唯一一次显式恢复动作：先二次确认，再由原生层对这一次调用追加原`--recover`并沿用当前mode重启helper，managed hashes／journal／原Host身份仍由helper唯一校验；其它unknown原因不暴露，失败仍落unknown，不自动重试、不清marker、不接管端口。
- **系统浏览器派发隔离（2026-11-09设计修正）**：长命helper中的ShellExecute没有外部GUI launcher不附着其父console的保证；已观察的额外成员尚未被身份归因，新一次原样捕获两轮均正常，不据此重签旧unknown或把Zen判为已证根因。把默认派发移入同一受信helper镜像的唯一短`DETACHED_PROCESS`私有role，不改原helper／客户端console、精确成员谓词、信号或Host／客户端／source原尾部。首次URL仅经父子私有有界单帧stdin，绝不进argv、env、日志、文件或GUI；role校验真实父身份／同镜像、规范本地入口与单帧EOF，OS调用前清除可被浏览器取得的材料／ack标准句柄，ack只保私有不可继承副本。父单次Start、输入交付、唯一Wait与自然双EOF分别核实，任何未知不ready、不重派、不自动Stop或强关；完整结束且OS明确拒绝与未知分型。短role固定STA线程并用ShellExecuteExW显式控制DDE派发，不把NOASYNC或短role退出当URI消费／浏览器退出证明；按现有合成HTTP及fragment实际检查覆盖当前默认handler。只补隔离保证，不新增业务owner、外部broker或通用shell入口；实际仍只用新合成源码，真实Workbench旧unknown现场继续保留。

### 无参数双击与Workbench视觉承接（2026-11-09）

承接[用户恢复修复与交付的明确要求](<../../.specify/memory/authorization.md#003-launcher-delivery-workbench-style-20261109>)，只细化原FR040／041及T070／073，不扩大业务权限。无参数EXE按自身所在目录选择唯一`launch.json`，严格校验其五字段、版本、同目录launcher／runtime及各自SHA256，再沿原loadRuntime／helper校验；不从cwd、PATH、搜索目录或任意浏览器输入猜配置。缺失／漂移拒绝且不取得运行资源，原显式`--runtime`保留为受信高级／实际测试入口。交付是EXE＋原helper／适配器／受信配置的完整程序目录，不承诺单文件或自动安装WebView2；原双击入口只在新目录通过对应实际门后切换，不覆盖旧活镜像。

开发交付配置指向真实相邻Workbench仓库，沿其原Vite构造与已有依赖，普通固定包不变；验证HMR变更仍只写新合成副本。已核原Workbench现在存在受信第三参数`developmentRuntimeConfig`／`cacheDir`接缝：本仓Node适配器只为每次原构造创建node_modules下唯一新的`.vite-aboard-*`缓存叶并经该原接口传入，不写Workbench实现，不复用或清理旧`.vite`／旧unknown缓存，不把浏览器／CLI输入变成Vite配置。缺该原接口或返回非唯一cacheDir即明确拒绝，不静默回退共享缓存；保持原构造、两origin、fs／CSP／noDiscovery和原source关闭／Wait／EOF。相同真实源码的只读输入与独立新缓存不再等同于复用旧运行；原旧进程、home、marker及未知尾仍保留，新节点只管理本轮。新构建与新的独立验证保留输入／产物及原结束事实，不复用旧unknown根，也不重试先前被安全网拒绝的旧产物复制命令。

视觉从Workbench现有`src/ui/styles.css`语义tokens／系统字体与`src/app/App.tsx`纯CSS叠片品牌承接：中性浅深背景、墨蓝强调、小圆角及紧凑分栏／行层级；不新增字体、网络图片或依赖，不复制Workbench业务页面。启动器保原模式→主操作→真实总体／组件状态→渐进细节与常驻阻断原因，维持Base UI键盘语义、三态主题和小窗口／长错误可达。具体tokens及原来源核对后在本仓前端最小落地，不让视觉调整改动有限IPC或真实状态推导。

### 布局、主题与验证设计

- 窗口上方放Aboard与三态主题，主面板按模式／主操作→总体状态→Host、Workbench入口及开发源码紧凑行排列；行只保概念短标签、状态与必要端口，不再有重复职责列或大段教程。就绪状态才给打开工作台，运行期间模式锁定；路径、版本、脱敏有界日志和高级能力放可键盘展开细节。失败原因、unknown及下一动作常驻，不依赖tooltip或颜色。无静态预览切换器。
- 主题默认system，偏好只含有限theme值与版本，原生层白名单存入独立launcher偏好；跟随matchMedia实时更新，显式light／dark优先。主题不调用Start／Stop／业务，不改系统或Workbench设置。使用语义色tokens、图标＋文字、可见focus、禁用／pending和完整错误换行；100%／150%实际缩放分别检查。
- 同一Wails→原Host／客户端→浏览器保存／重开→原Stop联合验证只在测试二进制中替换唯一的浏览器派发边界：原`openSystemBrowser`保为包私有函数值，生产默认仅执行上列受信隔离派发，测试替换只发生于外层；私有短role不再调用外层而递归，且没有生产env测试开关、GUI材料入口或新业务CLI／RPC。独立强opt-in的`_test.go` worker校验本轮新合成根后注入固定私有Chrome派发，再走原main／control／真实ready；不经noBrowser分支、不伪造ready、不另起第二Host／客户端owner。首次URL只在Go内存消费一次，原stdout／stderr协议不加测试输出；只另存与本轮绑定的有限bool／count见证，不含URL、正文或原错误。浏览器原句柄保到原main正常返回后才一次正常close及原Wait，最终见证与原helper唯一Wait／EOF共同决定成功；任一unknown保留现场，不自动收尾或进入第二轮。这是替换OS分发的测试联合证据，不声称验证用户profile／系统ShellExecute或零插桩发行E2E。
- FR036／SC022→T067–T069、T072／V039；FR037–038／SC024→T068–T072／V041；FR039／SC026→T068–T072／V043；FR040／SC025→T070–T072／V042；FR041与SC023→T069、T071–T073／V040及V041。原固定包及已验业务只按同输入复用，GUI信号／开发source／一次交接／主题新增分支必须实际验证，不用旧V026或静态预览签新门。
- 宪章逐项：单一原owner与正式数据库不变；每业务请求原身份／显式workspace与权限不减；只白名单控制无通用代理；真实合成闭环、原key与unknown优先；仅本仓固定依赖、不全局安装；模块、并发锁、实际delta与资源首尾按原规则；静态、组件、真实窗口／业务、权利／用户／发行分轴。版本或实现接缝因证据调整回填本节，不能以实现便利变更FR／SC。

<a id="host-go-source-restart"></a>
## US11开发模式Go源码变更：launcher-owned重建与有序重启（2026-11-13；实施已授权，尚未完成）

### 设计边界与未决接缝

本节承接[spec的US11／FR-042–045／SC-027–029](<spec.md#development-source-restart>)。用户已在唯一授权记录中批准tasks、只读analyze与受约束实施范围；本节仍不是tasks完成、实现完成或真实开发模式已支持的声明，必须按T074–T079和只读analyze的结果进入实现。普通／生产模式、固定包、真实用户数据及Workbench现有Go前门合同不变。本轮已部分实现显式opt-in的build-only降级，不发送Stop或激活候选；后续已补私有generation产物认证／helper admission、独立source lease及controller会话actor／native factory组合，已通过合成的同source顺序generation与最终退出／竞争测试，当时`loadRuntime`尚未准入自动restart模式；2026-11-17已补受限公开配置准入及其实际差集，见[本轮公开准入证据](<research.md#us11-public-restart-actual-20261117>)。2026-11-16[固定Sonic修复与实际闭环](<research.md#us11-sonic-compat-restart-20261116>)已取得新独立home的真实两代Host／client／helper正常Stop与新ready、同Vite保活及最终原尾／空Job；随后真实创建唯一合成Go输入，经原watch／ticker检测不同fingerprint后重建／正常重启也通过（257.37s），已核字节后移除该次自有probe。公开runtime已取得受限合成配置的真实两代重启证据，新配对隔离另有native HTTP证据；公开GUI操作与浏览器／HMR联合仍未验；组件事实见[原research](<research.md#us11-generation-admission-evidence>)，会话组合差集见[会话取证](<research.md#us11-session-orchestrator-evidence>)。后续[真实source／首轮会话调查](<research.md#us11-actual-source-and-retained-session>)已取得独立Node／Vite正控，但实际会话首轮initializing unknown、原owner及source仍保留；该旧会话没有第二轮或新ready；后续新独立home的正控不改写旧unknown，也不重启／清理其原owner。实际进度与未闭门只回[原任务](<tasks.md#development-source-restart>)与[原research](<research.md#us11-build-only-evidence>)，不能用候选构建通过关闭SC027–029。

现有launcher controller继续是唯一生命周期owner：watcher不能扫描PID／端口后自行发送控制消息，也不能向不属于自己的helper／client／Host发送stdin stop或TerminateProcess。需要在实现阶段验证并由owner实现一个受generation保护的“restart owned development run”接缝；不能假设当前固定`developmentClientDir`／SHA或`runtimeConfig`已经支持任意新client artifact选择。若该artifact selection、哈希认证或controller接缝无法在现有owner内安全完成，须停在构建成功＋人工Stop／Start提示，不伪装自动重启。

私有自动重启factory的会话目录必须由owner在受限的合成HomeBase下以create-only方式新建唯一`development-session-*`目录，不能直接复用HomeBase下已有的`development`现场。同一会话内各generation共享该新目录中的安装，source临时目录也归此会话；不同会话不自动继承安装、journal或unknown。先检查原manager准入、物理目录与合成路径范围，再分配目录和启动worker。普通／build-only／明确恢复继续走原launch路径，不借此分配新自动重启会话；保留失败时已创建的目录，不自动清理。该技术修正的组件证据见[会话目录隔离差集](<research.md#us11-factory-home-isolation-20261116>)；后续[原生factory真实差集](<research.md#us11-factory-actual-20261116>)已直接验证新home内的两代真实watch／正常重启／同Vite及最终原资源尾，不作为公开runtime或浏览器验收。

公开入口在空模式／`synthetic-build-only-v1`之外，现仅对显式`synthetic-restart-v1`合成开发配置准入：独立Host `.data`合成source须位于experience之外，create-only fresh home、固定不同loopback origins、原manager Job及三件产物内存receipt／pins仍是前置；普通／生产／恢复不启用。构建脚本以独立`-SyntheticDevelopmentRestart`选择该模式，`-SyntheticDevelopmentWatch`保留build-only语义，两者互斥。T078的Workbench设计／输入handoff已由原owner接收（WB132／WB133），不等于WB134／WB135浏览器／HMR验收。公开配置经`loadRuntime`进入原factory的真实watch、两代正常重启、同Vite和最终原尾已通过；公开GUI操作仍未验，缺失准入条件时继续拒绝／人工Stop／Start降级。历史接缝与失败保留在[原调查](<research.md#us11-public-admission-handoff-20261116>)，当前实现、复用范围和未闭门见[公开准入实际差集](<research.md#us11-public-restart-actual-20261117>)。

两代配对取证沿原actual session夹具增加独立native观察轴：仅显式`ABOARD_US11_PAIR_ACTUAL=1`时，固定runner为helper构建`us11pairprobe`测试标签镜像；Host／client保持原包构建，三件产物仍各核build-info／SHA、私有receipt及自镜像准入。native-only的命令准备接缝只为该子进程继承匿名pipe；普通调用传nil，runtime／renderer均无此输入。测试标签仅将一次系统浏览器派发改为该pipe内的原可信ready URL，首业务前去除环境中的句柄标识并取消再继承；材料不得经普通stdout／launcher事件、文件或renderer转交。原两代间正常Stop／Wait／EOF、同Vite和最终Job排空不变。原生测试用真实HTTP配对及Host context身份而非HTTP200／page事件判断，第二代先拒绝旧code／token，再明确新配对，核旧page／代次／CSRF混用拒绝与新context可用。此为instrumented helper的native协议证据，不签公开GUI、浏览器Document或Workbench HMR，亦不修改正式配对协议。

日常开发采用用户已接受的普通开发模式：直接使用真实Workbench检出，CSS／叶UI通过Vite HMR更新；Go修改按需经固定runner构建，再由用户通过原启动器正常Stop／Start，不承诺Go热补丁。此选择不启用合成自动restart，也不撤销本节保留的T074–T079及其安全／验收义务。浏览器A／B／C改由Workbench原owner在真实开发会话中手工观察，或复用已有Playwright能力：A核旧Document／旧能力拒绝、迟到Response与continuation隔离及零自动业务重放；B核新代次通过本轮可信入口显式重新配对，旧token／配对码不复用；C在同一Vite存续期间核CSS／叶UI无需额外pair／boot／confirm，核心修改按合同新Document各一次boot且旧能力拒绝，以及断线重连不自动重放业务。Host只提供环境／ready及其持有资源的正常Stop、原Wait／自然EOF与Job排空事实，不代签浏览器结果。人工完整Stop／Start可能重建Vite，不能据此证明自动restart跨Go代次保留同一Vite；两种证据分别记录。

既有[联合内存接缝](<research.md#us11-joint-memory-seam-20261117>)与[源码接缝回执](<research.md#us11-source-seam-20261118>)保留为测试专用设计及历史证据，停止扩展coordinator／worker、双向pipe握手、hold／advance、`host-ended`和完整指纹／realpath接收门；这些装置不再是A／B／C验收前置。原可信入口仍只经受信交互／内存通道，不写文件或普通日志；资源归属、unknown保留及原尾义务继续有效。真实source与Host外置cache接缝已有独立source生命周期证据，但`SourceCacheRoot`目前仅用于私有／joint夹具，普通产品路径仍在Workbench的`node_modules`下创建`.vite-aboard-*`缓存叶，不能宣称外置cache已交付普通开发。用户取舍与适用边界见[本次决定](<research.md#us11-development-acceptance-simplification-20261118>)。

### 选定流程

1. **限定输入与事件合并**：在launcher-owned开发运行或其明确受控开发会话中，路径先相对Host根规范化，只监听匹配`cmd/aboard-host/**/*.go`、`cmd/aboard-client/**/*.go`、`tools/experience/**/*.go`、`internal/**/*.go`且排除`*_test.go`的运行artifact源码，以及精确根级输入`go.mod`、`go.sum`、`tools/go.ps1`、`tools/compat/prepare-module.ps1`、`tools/compat/libc-windows-flush.json`；`cmd/aboard-launcher/**/*.go`、`tools/go.ps1`或`tools/compat/prepare-module.ps1`任一变更只提示人工重建／复核，并锁止后续自动构建直至新owner重新确认输入；不得自动执行已修改的脚本或重启当前launcher；排除`.data/**`、`delivery/**`、journal、generated evidence、specs、skills、Workbench、构建输出及watcher自身输出。兼容生成物与module cache不成为事件输入。保存事件以300–500ms有界防抖合并；监听范围是开发输入定界，不是HTTP文件授权。launcher自身源码不由运行中的旧launcher监听更新，修改launcher须手工重建／重启controller；Vite source继续用既有watch/HMR，不因Go重建重启。
2. **先构建、后触碰运行**：使用项目固定`tools/go.ps1`及其Go1.27.2／Windows amd64／CGO=0／兼容module锁，从Host根顺序执行三次独立固定runner调用：`tools/go.ps1 -GoArgs @('build','-o',<fresh-host-path>,'./cmd/aboard-host')`；`tools/go.ps1 -GoArgs @('build','-o',<fresh-client-path>,'./cmd/aboard-client')`；`tools/go.ps1 -GoArgs @('build','-o',<fresh-helper-path>,'./tools/experience')`。三个输出路径各不相同且同在`.data`下全新、带generation的唯一目录，三次全部成功才认证完整闭包；不覆盖、移动或删除活／旧二进制。允许的兼容输入仅为`tools/compat/prepare-module.ps1`、`tools/compat/libc-windows-flush.json`及既有`.data` cache digest；缺失或digest不匹配时拒绝，不下载或修复。构建前核当前generation、owner、工作区／journal为独立合成输入；受信manifest记录generation、输出根内相对Host／client／helper路径、GOOS／GOARCH、版本、各SHA256、source-input fingerprint及artifact身份；manifest摘要须由构建owner留在本轮内存receipt中传给controller/helper复核，不以可改写manifest自身建立信任。构建失败、输入漂移、输出已存在、路径越界、版本／架构／哈希／manifest核验失败，旧运行继续，绝不发送Stop。所有构建输出进入有界脱敏诊断，不含pairingCode、token、bearer、凭据、正文或秘密。
3. **owner内一次正常停止与会话source保活**：按2026-11-13用户澄清，launcher controller持有一个开发会话owner；该owner独立持有唯一Vite source lease及原进程／管道尾，再顺序持有各generation。只有新artifact闭包通过认证、当前generation仍匹配且原source仍健康，才调用该generation的既有一次Stop；沿`tools/experience`的Host、client、bridge及helper finish／close链，分别等待原Close／Wait／EOF、排空及持久结束事实。generation切换不Stop／替换／重新启动Vite，必须保留同一source进程、owner及仍待自然完成的Wait／EOF，不能把活跃source标成已结束。禁止旁路helper控制台；不把端口消失、HTTP状态、HMR断开、进程不存在或超时当物理尾。任一generation资源缺尾／Stop失败／source不健康或owner断开／generation竞争立即保留会话、原run与新artifact、sticky unknown及原因，不重发Stop、不强杀、不清marker、不自动重试。
4. **同一owner启动新generation**：只有上一轮Host／client／bridge／helper全部资源known且正常结束、同一会话的原Vite source仍健康且明确归该owner持有，且原owner能验证受信manifest中的相对路径、SHA256、架构／版本与artifact身份，owner才能把已认证Host／client／helper artifact闭包作为受信generation配置传给既有launcher／experience启动流程；watcher不得直接传任意路径。当前`verifiedProducts`仍固定Host产品路径／SHA，`verifiedDevelopmentClient`仍固定开发client路径／SHA，必须由owner接缝显式接收本轮内存receipt并逐项复核；若无法实现，按下文人工降级。当前固定`developmentClientDir`／SHA未证明支持任意generation，若代码核验不能建立该选择接缝，必须停在构建完成＋人工Stop／Start提示，不能称为自动重启。沿原Go public origin、固定不同source origin、workbench-dev与`localWebGoReady`流程启动；Vite source不因Go变化重启。新ready必须来自Go真实listener／既有事件，不以HTTP 200、端口开放或子进程存在代替。
5. **浏览器与配对边界**：新轮产生新的ready与配对上下文，旧页面／token／pairingCode不迁移、不写日志、不自动重放；浏览器只在可信ready后得到清洁入口，用户刷新或重新打开并显式完成新配对。旧页面可显示“需重新加载／配对”，不冒已恢复会话；浏览器不是被watcher管理的生命周期组件。Host只记录Go／资源生命周期与ready事实；浏览器／HMR观察必须由Workbench原owner以明确handoff提供，现有Workbench WB任务未覆盖US11时记为unverified，Host不得代签跨仓浏览器或用户验收。
6. **普通与退出分支**：普通／生产模式完全不建立watcher。launcher源码变化必须人工重建并启动新launcher。开发构建失败保旧轮；用户正常Stop或退出整个开发会话时，先等该generation的原Host／client／bridge／helper尾，再由原source owner发送至多一次正常source Stop，等待原source进程Wait及stdout／stderr自然EOF和Close。构建仍在运行时也必须保留其原Wait，不取消或脱离owner。全部会话资源known前不发会话终止成功、不放行新Start或退出controller。Stop或任何Close／Wait／EOF unknown保原现场，使用既有GUI状态／恢复入口调查；不自动启动第二轮。

### 受影响组件、所有权与依赖

- 可能的实现写集（待代码核验，不在本阶段修改）：`cmd/aboard-launcher/controller.go`（generation与owner重启编排）、`cmd/aboard-launcher/native_windows.go`（受信artifact/runtime选择与认证）、`tools/experience/config_windows.go`（development artifact manifest）、`tools/experience/control_windows.go`／`main_windows.go`（真实结束链复用），以及新的Windows watcher／专用合成测试文件。watcher属于launcher／experience owner，不属于Workbench或Vite source。
- 不能直接复用当前固定`developmentClientDir`／`developmentClientSHA`作为任意generation选择证据；必须在实现前核artifact selection、helper／client配对、manifest／哈希与旧generation隔离。若接缝不安全，构建完成后不发送Stop、不切当前run；保留新artifact与脱敏摘要，向owner显示generation和受限相对路径。用户只可通过原GUI owner正常Stop；只有现有受信artifact选择流程可认证manifest并按本轮固定合成配置启动时，才可人工选新generation。否则不得声称该新包可直接启动，需人工使用既有固定launcher构建／启动流程生成并启动可认证产物；旧／新现场均保留，不自动清理，不旁路重启。
- 依赖顺序：先更新并批准本spec／plan设计→tasks阶段新增任务／验证→只读analyze→核对当前唯一授权与implementation门→实现watcher与owner接缝→合成生命周期验证→真实开发模式差集。不得修改既有T067–T073历史状态行或把本节设计映射成已完成。

### 需求映射与验证差集（提案，尚未运行）

| 需求 | 设计单元 | 最小验证与失败保护 |
| --- | --- | --- |
| US11／FR-042 | watcher范围、防抖、固定runner、唯一构建目录、输出脱敏 | 合成源码事件包含Go／根配置与排除目录；同一burst只构建一次；失败／漂移／输出冲突不Stop；普通模式不创建watcher |
| FR-043 | controller会话／generation、一次Stop、Host/client/bridge/helper真实尾及独立source lease | 每轮恰一Stop并取得generation各Close／Wait／EOF，原Vite同进程健康且零Stop；最终会话Stop才取source原Close／Wait／EOF；Stop失败、source不健康、owner丢失、缺尾、竞争均sticky unknown、不重试、不强杀 |
| FR-044 | 受信新artifact选择、既有workbench-dev、ready与新配对 | 新generation真实`localWebGoReady`；旧pair/token不复用；Vite不重启；浏览器重新配对；artifact缺接缝时安全降级人工流程；浏览器/HMR事实必须由Workbench原owner以明确handoff提供，Host不得代签 |
| FR-045 | 开发／普通边界、日志脱敏、launcher自身手工更新 | normal／production无watcher；日志不含secret；launcher源变化要求人工重建；不能接管外部进程 |
| SC-027–029 | 端到端独立合成开发环境 | 构建、停止、物理尾、ready、浏览器配对分别取证；HTTP／进程／HMR／构建通过均不单独签生命周期或用户接受 |

### 失败、恢复与安全回滚

- 构建发生在Stop之前，失败不影响旧run；新目录保留用于诊断，不能覆盖旧目录。
- Stop之后任一尾unknown不允许启动新generation；保留原home、marker、旧／新artifact及原因，沿现有unknown／恢复入口处理，不自动清理或重试。
- 新generation启动失败只由owner报告其本轮失败／unknown，不回头重启旧generation，不把旧页面或旧配对恢复为有效。
- 只有明确的实现授权与后续任务允许时，才可定义生成目录保留／人工清理策略；本设计不授权自动删除任何旧产物。

### 宪章逐项核对（设计符合性，未运行）

- **INV01–03**：Host／DB／journal／正式授权仍由原owner持有；watcher只触发开发构建与owner控制，不造业务状态、权限或第二数据库。
- **INV04–06**：仅固定源码根与合成home；不从浏览器或任意路径选择Host，不接触真实数据，不初始化／修复／迁移；Vite source与Go业务前门仍分离。
- **INV07–10**：输入漂移、构建失败、unknown、Stop至多一次与sticky现场保留；不强杀、清marker、重试业务、重放配对或改变原key／journal。
- **INV11–15**：新artifact先认证后停止；generation／artifact／source／client／Host生命周期分轴；不以超时、HTTP、进程或HMR代替Close／Wait／EOF。
- **INV16–18**：watcher不取消accepted业务、不释放外部锁、不越权控制其他进程；新轮重新核身份／配置／权限与pair，旧响应／旧页面不进入新代。
- **INV19–21及VI/VII**：独立合成资源、有界日志与唯一目录；普通／生产无watcher；仅在实际代码、固定runner、真实生命周期和权利／用户／发行分轴验证后分别报告，不把本计划当通过。

实现与验证仍未开始；本节的所有检查均为提案，需在tasks／analyze／implementation阶段落实并保留失败／unknown证据。

<a id="us11-init-diagnostic-gate"></a>
#### 首轮初始化兼容修复（2026-11-16；第32项续修授权，保留旧unknown）

[保留会话调查](<research.md#us11-actual-source-and-retained-session>)证明当前固定Go1.27.2依赖图在main之前执行Sonic1.15.0的包初始化warning，单条stderr已足够使严格`init.diag.empty()`拒绝；旧进程原始stderr未取回，不将静态因果链冒称唯一实际原因。2026-11-14曾提出只在development init扩大精确notice接受的方案，尚未实施；当前用户明确要求继续修复兼容并跑真实闭环，采用下述更小的依赖副本修正，替代该未实施提案。现存unknown的owner、Node、Vite、管道和pins一律不重放、不Stop、不清理。

- **固定副本**：沿既有固定runner及prepare.lock，在已手动复核的`tools/compat/prepare-module.ps1`生成Sonic1.15.0副本。仅原`internal/compat/warn.go`的SHA256为`8ff17c50aed78f5a353ba04796a233891d82c025d82b4fd369b0fc6e54c17e4f`且Go1.27.2／模块版本匹配时，将该函数在副本中改为no-op，并把已知fallback与source／generated摘要记录到`sonic-compat.json`。全部其它模块字节、LICENSE及`encoding/json`回退保持；不声称原生加速兼容，不修改原模块缓存或共享go.mod/sum，不下载、升版或降版。生成副本内容漂移／额外文件拒绝而不静默修复。builder在全部三次构建期间pin原warning源码；脚本仍属手动变更锁止输入。
- **接受门不变**：Host init、serve、普通client及source继续原`empty()`严格诊断；没有新增消费端白名单。原Wait、initialized事件、完整协议、非零退出、超时、unknown保护和全部资源尾不变。历史有限角色既有`selfStartupKnown`判据不借本次扩大或删除。
- **验证差集**：合成副本测试核稳定字节、空文件、版本拒绝、源摘要拒绝、生成漂移不修复与额外文件拒绝；固定runner实测Sonic.APIKind为UseStdJSON并完成typed presence序列化／Eino实际Invoke，重跑Agent Eino与原严格诊断／source／session负例。随后在全新唯一home运行真实两轮，使用当前US12的同一个managerJob持有编译、source与helper；正常session/source原尾到齐后再核Job空并关闭。未知保留Job，禁止无条件defer Close触发KILL_ON_JOB_CLOSE。两轮ready不替代新配对、浏览器HMR或Workbench owner handoff；注入watch通知不替代真实源码编辑。实际结果归[原research](<research.md#us11-sonic-compat-restart-20261116>)和T074–T079／V044–V048，不改旧失败。
- **准入门**：在真实生命周期及输入身份门取得前，`loadRuntime`仍拒绝`synthetic-restart-v1`；不以本节或构建成功宣布runtime已支持自动重启。

<a id="tray-local-manager"></a>
## US12托盘常驻本地管理器与生命周期保障（2026-11-16；实现已接线，验收分支未全闭）

承接[已批US12](<spec.md#tray-local-manager>)与[唯一实施授权](<../../.specify/memory/authorization.md#003-launcher-tray-manager-20261116>)。本节只给已交付的`cmd/aboard-launcher`控制窗口补"隐藏可找回／退出有排空／异常有归属／重开有检查"四项形态，不改原helper／Host／客户端／source的排空链、精确成员谓词、一次中断、首Wait／EOF、journal或managed hashes，不新增第二阶段owner。

### 技术选择与既有接缝

- **托盘不新增固定依赖**：Wails v2.11.0无托盘API，第三方systray库属新的固定依赖，需另批；本设计直接用已在`go.mod`的`golang.org/x/sys/windows`调`Shell_NotifyIconW`，自建隐藏顶层消息窗口（`RegisterClassExW`+`CreateWindowExW`，parent=0）在锁定OS线程的独立goroutine跑`GetMessage`循环；`HWND_MESSAGE`收不到Explorer的`TaskbarCreated`广播，故此处按已核Win32契约调整，广播后重建图标失败即显示管理窗口，与Wails自身窗口过程、消息循环互不接管。托盘项只映射同一`controller`的既有动作（显示管理窗口、`openWorkbench`、`stop`、新的`exit`），可用性由同一`Snapshot`派生，不读端口／PID、不接受托盘侧任意命令或路径。
- **隐藏／显示只动窗口**：`runtime.WindowHide`／`WindowShow`（`wails/v2/pkg/runtime/window.go`已核`WindowHide`/`WindowShow`/`WindowUnminimise`在v2.11.0存在）不触碰`Snapshot.State`、不发任何控制帧、不改home；托盘可用时X恒为隐藏（包括`Owned`、`developmentBuilding`与unknown），首次提示使用spec原文。托盘创建失败或`Shell_NotifyIcon`回调失效时保留原可见出口：X继续走既有`launcher:close-request`取消／停止后关闭对话框，绝不出现"唯一入口已隐藏"的孤儿。
- **单实例先于`launcherLock`**：`Local\`命名互斥体（名含`HomeBase`规范路径与`ProjectRoot`的SHA-256，`Local\`保证同Windows登录会话）判重；第二实例不再`nativeError`，改为`OpenEventW`同名事件、`SetEvent`后以退出码0结束；第一实例在该事件上等待，收到即显示并前置窗口。事件不携带命令、URL或秘密，失败即明确拒绝而不是猜测激活对象。`launcher.lock`与原home `run.lock`的排他语义不变，仍是运行权的唯一凭据。
- **归属保障用Job Object**：`CreateJobObjectW`+`JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE|JOB_OBJECT_LIMIT_BREAKAWAY_OK`（`Local\Aboard.Manager.v1.<pid>.<birth>.<nonce>`唯一命名，拒绝已存在对象）；launcher持唯一不继承句柄。固定Go1.27.2的`SysProcAttr`无Job句柄属性，故`launch`／`launchDevelopmentGeneration`／管理器直启source与开发构建采用`CREATE_SUSPENDED`→`AssignProcessToJobObject`→恢复原线程；归属建立失败只终止尚未获运行机会的本次子进程并完成唯一Wait。helper首个业务动作前以短暂QUERY句柄核`IsProcessInJob`，关闭句柄后才继续；不遗留可延迟kill-on-close的子句柄。Host／客户端／source及generation后继自动继承，禁用silent breakaway；仅系统浏览器派发短role显式`CREATE_BREAKAWAY_FROM_JOB`，浏览器、ShellExecute链及外部哨兵排除。正常Stop／超时仍守原契约；仅manager异常消失由内核终止域内进程，**不**签物理尾、journal结果或unknown。
- **启动检查只读**：`runtimeConfig.examine(mode)`核helper／driver当前字节与SHA；`examineRun(home, mode)`严格只读`experience.json`及managed hashes、以`OPEN_EXISTING`试开`run.lock`（**不**创建文件），不调用会Mkdir／保存的`loadSettings`。仅`running=false`且配置一致可判clean。新managed运行在原run.lock内、`Running=true`前记录`manager-run.json`（home、manager／helper PID+FILETIME、唯一Job域）；旧running记录缺身份只能unknown，不凭PID、空端口或空锁推断可恢复。原PID存在且birth不符为unknown，精确身份仍活或Job有成员为busy；只有原manager／helper已结束且Job为空／已消失才recoverable。分类保持`checking/clean/recoverable/busy/drift/unknown`，不访问DB／journal、不启动服务、不写marker、不重放；显式Recover时管理器再查，helper持原锁重核收据／managed hashes／原journal准入并保留旧收据。该收据仅为归属证据，不是业务owner或恢复许可；检查不把历史unknown洗成正常结束。

### 窗口、托盘与退出语义

- 关闭按钮：托盘可用时恒为**隐藏**，包含运行中、构建中与unknown，首次实际隐藏按FR-046提示；托盘不可用时保留可见窗口与既有`close-request`决定（取消／停止后关闭），unknown仍拒绝停止后关闭。此项按本轮用户批准的C1修正，与FR-038／FR-046保持一致。
- 退出Aboard（托盘或窗口）：置`exiting`截止新的Start／Recover／模式切换／开发重启（`developmentWatch`在该布尔下不触发构建），`Owned && !stopSent`时至多一次原`Stop`，等待原`finish`；`finish`只有在`!Owned && !developmentBuilding`且本轮无未确认尾时才`allowClose`并`requestClose`，否则回落unknown并保留窗口与托盘。若原helper的唯一Wait及两管自然EOF均已确认、无开发构建且唯一Job的ActiveProcesses为0，明确Exit可结束仅业务结果仍unknown的管理器；此分支保持原State／Owned、marker与journal，不签正常结束。无本轮自有资源或仅历史记录时直接退出且不启动任何服务。`exiting`与界面禁用态同源，退出中仍可观察排空状态。
- `Snapshot`新增`exiting`、`preflight`、`tray`（`ok`/`unavailable`/`unknown`）三个只读字段，均不进`Components`、不参与运行状态推导；`pageSession`语义不变。

### 需求映射、失败边界与已验证前提

- FR-046／SC-030→T080、T082–T083／V049；FR-047／SC-031→T081、T083、T087／V050；FR-048／SC-032→T084／V051；FR-049／SC-033→T085–T086／V052；FR-050／SC-030／SC-034→T080、T082–T083、T087–T088／V049、V052。原SC-022–029只按本批实际delta复用，不因新通过改写历史失败或unknown。
- 失败即保留：托盘创建／回调失败→`tray=unavailable`且不隐藏；Job创建或归属自证失败→不启动业务、不落`Running=true`、保留原错误分类；单实例归属无法验证→退出码2并明确提示，不激活任何窗口；检查观测缺失→`unknown`而不当作`clean`。四种失败都不清marker、不强杀、不自动重试。
- 已核前提：Wails v2.11.0窗口API存在；`tools/go.ps1`固定Go1.27.2／windows／amd64／CGO=0且`-modfile`禁改，新代码只能用已在`go.mod`的模块；`win.CreateFile`／`GetConsoleProcessList`等既有调用模式可直接复用；`isolatedHostConsole`不能换成`CREATE_NO_WINDOW`的约束继续有效。
- 宪章逐项：INV01–03 仍由原Host／DB／journal持有，托盘与job不产生业务状态；INV04–06 只用固定合成home、不碰真实数据；INV07–10 退出／异常都保留现场、Stop至多一次、不重试；INV11–15 归属终止不签物理尾，托盘不替代Close／Wait／EOF；INV16–18 检查无副作用、恢复重新准入；INV19–21 有界日志、独立合成资源、分轴报告。本节为设计提案，实现与验证按T080起顺序落地并分别留证。

<a id="integrated-titlebar-details"></a>
## US13一体化标题栏与底部诊断面板（2026-11-16；实现已接线，完整验收未闭）

承接[US13规格](<spec.md#integrated-titlebar-details>)及[具体批准](<../../.specify/memory/authorization.md#003-integrated-titlebar-details-20261116>)。集成与文档由lead负责；原生窗口与前端可在以下接口固定后分别实施，不修改controller、helper、Job或旧运行数据。

- **原生窗口**：Wails固定v2.11.0已有`Frameless`、最小尺寸、拖动区域、`WindowMinimise`／`WindowToggleMaximise`／`WindowIsMaximised`；启用Frameless并保留默认Windows边缘装饰与可缩放性。只新增有限`App.WindowAction(action string) error`（`minimise`／`toggle-maximise`／`close`）及`App.WindowState() (WindowState, error)`，`WindowState{Maximised bool json:maximised}`；nil context及未知动作明确拒绝。close调用已核Windows frontend `Quit`，其先执行同一个`OnBeforeClose`，不直销窗口／进程；明确Exit原绑定不动。原生窗口显示动作不访问业务controller方法。前端只绑定这两个方法，不暴露runtime通用JS／命令入口。
- **统一标题栏**：复用原品牌／主题组件与lucide图标，拖动只标记空白／品牌区`--wails-draggable: drag`，主题／按钮明确no-drag；固定Wails拖动脚本仅处理单击（detail=1），未提供双击处理，因此拖动空白区另以onDoubleClick调用有限toggle-maximise并排除交互控件；真实窗口核没有双重切换。最大化状态通过有限查询在初始、resize、focus及动作后重取，活动状态只用于外观。保留按钮名称／键盘焦点、系统窗口标题、主题和现有关闭确认；不增加框架或依赖。
- **诊断与滚动布局**：整窗固定视口grid／flex、各收缩容器`min-height:0`；标题栏、模式／运行主操作和footer保留位置，组件／辅助说明必要时在独立内容区滚动。底部诊断面板默认关闭，环境／日志使用既有Base UI Tabs；normal与expanded两档面板高度有界，独立内容viewport承担唯一滚动，日志ol取消自身max-height／overflow。长字段wrap，关闭回触发器焦点，Escape仅在面板内且无高优先级对话框时生效。日志不自动scrollIntoView；保留tab内容与其阅读位置，避免快照更新重建滚动容器。
- **验证与映射**：FR-051–052／SC-035／SC-037→T089、T090、V053、V055；FR-053–054／SC-036／SC-038→T090–T092、V054–V055。先组件验证有限动作拒绝、X同入口、面板键盘与无副作用，再真实WebView量测根／内容scroll尺寸、长路径30日志、最小／默认viewport及100%／150%布局；真实Wails验证窗口按钮／拖动／最大化／关闭隐藏及普通／开发原排空。真实DPI只在已有环境验证，不改系统设置，缺失组合单独unverified。用本轮新合成home／端口与新输出，不覆盖用户r6。旧US12完整SC与US11未验项不补签；旧Job／恢复等实现未变证据复用，变动关闭／布局由本轮差集覆盖。
- **宪章逐项**：INV-01保原业务owner；INV-02、INV-03不增加业务资源／当前工作区；INV-04、INV-05新验证home不复制身份／凭据；INV-06只读检查不变；INV-07不补种失败目录；INV-08保实例／run排他；INV-09、INV-10不签保存／未知；INV-11、INV-12、INV-13不写候选／投影／对象；INV-14不承诺断电原子性；INV-15、INV-16保原唯一Wait／EOF与排空；INV-17显示／隐藏与Stop分离；INV-18批准仅覆盖本节；INV-19不改变执行预算；INV-20白名单日志不扩秘密；INV-21不宣称Frameless或Job为安全沙箱。无新增违例；实际运行、环境及未闭门见[原任务](<tasks.md#integrated-titlebar-details>)与[原证据](<research.md#us13-titlebar-details-20261116>)，不以本段设计声明代验收。

<a id="multi-tab-connection"></a>
## US14多标签接入与连接状态（需求已批；设计与实现分轴）

承接[US14](<spec.md#multi-tab-connection>)与[唯一批准](<../../.specify/memory/authorization.md#003-multitab-connection-20261116>)。私有字段只在[protocol detail](<design/protocol-consumption.md#multi-tab-connection>)维护，Workbench原001引用消费，不复制公共DTO或授权正文。

- **凭据与页面**：将原全局单token拆为短时一次Open票据、仅新Document准入的continuation、仅当前Document动作token。bootstrap采用严格v3，业务action外壳仍v2。continuation只放sessionStorage，动作token只留本load内存，不广播凭据；刷新／复制均建立新Document，不按来源退休其他页。每load新admissionId只发送一次，网络未知不重试；同id消费事实保留至client截止。普通Web只能证明server lease，不能由刷新／pagehide推断精确物理Document已结束；前端不可逆load guard、BFCache恢复重新准入与有限本页退休分别负责各自边界。
- **有界归属**：全handler原16页面／8在途预算保持，pending、retiring、未知尾计额，不能为新页驱逐旧页。boot消费表最多64条，成功、失败或未知均不因回包／本页退休删除；满额拒绝继续boot，可信Open的新pair仍受16页限制，不伪称刷新能解除容量。continuation限当前client寿命，client截止全部失效。每页自己的scope退休集合替代全局web.retired；原native首退休成功及实际动作归还后才回收，失败不自动重试。
- **native隔离**：WebPages.Open合并Document校验与candidate打开，签名为`Open(context.Context, PageBinding, PageBinding) error`，profile只在本次调用栈；删除global validatedScope，避免两个页面交错使用profile。每个页面沿独立Lifetime／binding／workspace epoch准入及交付。共享原生connection及journal仍是单调用契约，Web hooks在进入它们之前沿同一BridgeSession串行准入；等待保留原handler在途额度、响应原ctx取消及截止，不增加尝试或自动重发。Context、业务、Open及Retire各获取一次，内部binding检查沿原连接，不递归取门；End／Cutoff独立执行。全client Exit先截止所有Document与active Lifetime，再按原排空End一次；单页退休不调用End，也不取消已提交业务。
- **可信打开链**：launcher明确Open经原helper stdin发送有限请求；helper向本轮client新增私有stdin控制发送关联请求；client将新票据放专用可信stdout帧，helper截获、校验关联并调用现有系统浏览器入口。票据不进入launcherEvent、GUI、日志或诊断。首开保原入口，后续每次新票据，Stop／Exit截止拒绝新Open，拒绝／未知不自动再发。不同于浏览器无材料clean GET，后者只显示未连接及可信入口，不自行向Host索要凭据。
- **界面与退出**：区分无接入材料、连接中、已连接、当前页失效、容量不足、明确拒绝及结果未确认；只按有限原wire事实给下一步，不猜其他页存在或Host停机。各页草稿／预览／确认对象／迟到请求保原捕获binding；重接不重放业务。退出确认明确影响同客户端全部页面，独立CLI不受影响。业务领域未接入与连接失败分别呈现。
- **责任与验证**：协议代理负责internal/clientbridge及internal/clientnative原Web桥；Workbench owner只写其原001设计／任务与桥／UI；lead负责launcher/helper/client控制链、集成接收与真实普通／开发新包。FR-055–056／SC-039→T093–T095、V056；FR-057／SC-040→T093、T095、V057；FR-058／SC-042→T095、V058；FR-059–060／SC-041／SC-043→T093–T096、V057–V059。先并发用途隔离、跨页迟到和全截止组件闭环，再新独立输入实际多页保存／重开与正常排空；浏览器复制／BFCache按实际可观测分支记录，组件不冒充真实。旧包及用户运行不改，旧T088/T092/US11未验门不补签。
- **宪章**：INV01–03 DB与原Host动作唯一owner、每动作显式workspace/身份；INV04–08仅新合成输入、无补种／全局设置、原锁与检查无副作用；INV09–14原receipt/key/unknown/候选校验与持久化语义不变；INV15–17每页逻辑截止不代物理尾，关页不取消Run，全client沿唯一End/Wait/EOF；INV18只按本次跨仓批准；INV19原全局预算不乘；INV20秘密不出可信链；INV21不把本地桥／Job当沙箱。没有新增框架、依赖或公共Host接口。

<a id="host-runtime-refresh-20261106"></a>
### 明确新包的体验入口更新

沿[本次明确授权](<../../.specify/memory/authorization.md#003-host-runtime-refresh-20261106>)只更新原体验helper的固定包描述／独立Go规范化Expected和新文件名选择，沿R83冻结兼容normal Host／CLI；本批v1 UI不混入当前v2产品。接收器仅将build-candidate的显式目录语法扩为原wb-preload-build及chrome-align两前缀，保持raw pins、完整来源／许可图、有限原Host生成绑定、五旁车闭包及全部资产门，不复制、改名或重签生产包，不影响其他模式。helper不覆盖旧运行镜像，原退出／重开修复完整保留；新独立check-*只测原保存／重开和正常Wait／EOF，默认真实数据及共享进程不碰。新选择只在用户正常退出后下次启动生效，不是热切换，也不是Source／License／真人／发行接受；进度只归[原tasks](<tasks.md#host-runtime-refresh-20261106>)。

<a id="workflow-workbench-integration"></a>
## Workflow单域Workbench消费设计（US9；2026-11-07，设计／实现未验）

来源为[同语义已批US9／FR-032–035／SC-018–021](<spec.md#workflow-workbench-integration>)、[唯一阶段授权及批准快照](<../../.specify/memory/authorization.md#003-workflow-workbench-design-20261107>)和[Workbench原设计](<../../../aboard-workbench/specs/001-workbench-m6-ui/plan.md#workflow-workbench-integration>)。这是原003首片text-only约束的窄例外，不重开006／008业务取舍；设计批准不自行授权实施，后续代码／运行只沿[实施授权](<../../.specify/memory/authorization.md#003-workflow-workbench-implementation-20261107>)，不迁移旧用户数据；本节以后各“16动作／仅M1”沿其原基础片含义，不能覆盖此例外或被用来扩大到通用AI／安装管理。详细私有字段只有[原protocol detail](<design/protocol-consumption.md#workflow-workbench-integration>)一个owner；技术依据与拒绝方案见[R90](<research.md#r90-workflow-workbench-design>)，进度只归[原tasks](<tasks.md#workflow-workbench-integration>)。

### 设计、依赖与责任

1. **Host窄桥owner**在原clientbridge action白名单／strict decoder和原clientnative Connection.RequestJSON增加29有限动作：11 assembly、12 definition/Run、resource按id/版本两读＋独立Apply、3条metadata线索动作。统一复用原private v2 Document／binding、generated DTO/schema／route／响应与关联校验；不加新HTTP入口、BFF、通用方法代理、业务DTO或公开API。Host本轮文档由当前Host子代理独占写；Workbench原owner负责其文档及后续授权UI消费；集成／Git协调由父代理负责，不自动commit或push。
2. **精确支持与原授权owner**：原M1 text/2/1不变；assembly仅minimal-capability-assembly/8/7，已有Workflow及resource消费仅workflow-first-slice/6/5或8/7。installation schema／profile／supportedOperations只说明支持，逐操作仍由当前installation.operator／workspace.read／workspace.write／workspace.execute／workspace.run.read／workspace.run.cancel或workspace.operator原权限决定；不得把安装／组成／保存当成Run／Apply授权。当前WorkspaceView还须在真实open snapshot的6/5或8/7范围，沿[原当前权限投影](<../../internal/transport/http/capabilities.go>)逐项原AuthorizeHTTP及发布前Authorization.Check，投影既有workspace.execute／workspace.run.read／workspace.run.cancel；不从目录、成功GET或安装cap推导、不新增enum／grant，M1路径保持。需要协调的只是这份schema／相关行输入，不冻结其他Host工作。
3. **原006／008事实owner**：Workflow definition候选→独立保存、显式来源id／正version／digest、目标id／version／base、exact engine五字段、ready/missing分支及原record-commits独立Apply完整沿[006原入口及兼容设计](<../006-workflow-first-slice/plan.md#product-entry>)；选择／显式包准入／组成预览保存／prepare／分层状态／disable／普通明确open沿[008原公共合同](<../008-minimal-capability-assembly/plan.md>)。没有resource LIST或新WorkflowApply；资源原始文件不是第二事实源。分析核实原CommitRecord.knowledgeDerive／ResourceCandidateView.knowledge可达其他领域支路，故有限applyResource必须额外拒这两字段，只接native已验证的原Workflow ready结果热来源；同binding内有界候选摘要关联、失效拒绝／显式重读，不从cold恢复或自动读。完整规则唯一见protocol detail；这是FR032范围隔离的技术落实，不改公共DTO或开放Knowledge，须以可选域／伪造／其他来源POST0负例复验。旧状态GET不prepare；普通明确open只允许008已确认原intent、当前条件重核的新epoch／generation准备，不恢复旧操作权。
4. **原clientjournal owner**：FR015覆盖新8种变更的冷最小线索。沿同Store／meta.format1原DDL／N-U-Q及逐行MAC增加payload journalFormat2，旧text v1字节／handle不改；双解码全量验证后才筛选，旧reader遇v2拒绝。持久U及Consume Q已知＋热Attempt CAS才可POST；冷行不重建权能。3条新Document级本地动作单独列／原key只读调查／明确清一Q，权限由当前行目标核，绝不套text handle/ACK。run-start缺完整target投影、cancel无原key可观测正证、prepare投影遮蔽等保守拒清。容量、元数据／物理页边界、排他与unknown不松；本批只用新合成journal，无旧区／旧用户journal迁移或第二结果库。
5. **等待与交付owner**：私有contract逐动作分S/L：native总30/60s、write35/65s、UI40/70s；原单次10/30s取remaining最小值，原Host业务观察、Run/node期限不变。原M1 UI5/write10／响应1MiB及原在途／页面额度保持；超时不是cancel、排空或回滚。变更原key在发出前可见且durable消费；任何identity／binding／view迟到不污染新选择，原已受理效果与未知物理尾仍由原owner承担。
6. **Workbench／独立接收owner**：先消费这份严格字段与错误合同；Host有限schema及组件安全就绪后才真实UI接线。新明确候选以当前实际dirty/untracked参与输入机械生成五件及新receipt，由Host原接收器独立核九个唯一输入、Expected／Source／License／完整资源和新组合。旧006冻结snapshot／旧包／旧指纹拒绝／T055–058结果不重签。输入当前不一致时停局部接收门，不通过改SHA、猜latest或重跑旧验收求绿。

### T064当前已准备Workflow代次的目录承接

真实8/7纵切已组成保存／准入／Prepare并由原AssemblyState返回prepared与callable，随后引擎GET却仍取可信配置的固定generation；原008准备另发实际generation且Run沿已确认record.Engine核全五字段，故这是FR032–033／SC018–019的Host读模型映射缺口，不改需求、Run门或runtime／Kernel。仅在原`internal/installation/workflow_runtime_config_windows.go`及专用纯合成测试修复，由本Host owner独占；父仍独占运行中的Host与后续真实浏览器／CLI。

目录仍先核execute、原retained owner、当前epoch和同一entity；无owner／无slot不分配或Prepare。旧6/5保持configured projection原路径。只有同entity已保留的实际非configured代提供调查入口，才经原owner读取最小Identity snapshot核精确8/7，并复用原assemblyWorkflowState对当前已确认prepare、epoch、composition revision、activation／disable、原包准入和callable的核验；取该state携带的原record.Engine，完整五字段匹配原同entity publication，发布前再核epoch／owner／权限。8/7该路径失败或不匹配只不可用，不回落配置代、不stage／probe／发key／修改内容；不新增profile getter、选择缓存、第二事实owner或公共API。GET不恢复任何执行权，Run仍在其原门独立重核。

仅补当前动态正例及未准备／失败／陈旧代／错package或publication／禁用不可用、重复GET零Prepare副作用的合成分支，并复验受影响的原catalog空／未Open／当前授权保护；不重跑旧全矩阵。原74项构建资格增加本次两个源／测试及实际差集后，离线新Host-only构建并核真实PE ledger；旧client／WB固定包、TTL、权限、预算、DB和旧unknown不动。实施、合成与真实catalog／后续Run／Apply各轴的当前进度只回原tasks／R90；本设计段不以局部修复或合成通过代业务闭合。

### T060／T062原Receipt profile的可信映射差集

真实8/7独立Apply原key的单次Native只读诊断已证committed／known／drained，原candidate、workspace、key、resource、content／manifest和nextVersion／nextRevision均匹配，仅旧consumer硬编码的`m2-resources`不符。原Host资源提交及原key重建均按已验证schema7产生`m5-agent`，原OpenAPI允许该值、HTTP mapper原样传递；这是本片6/5与8/7消费的技术映射缺口，不改Host producer、公共合同或已提交事实。

仅在原clientjournal的现有可信WorkspaceView核验链推导唯一expectedReceiptProfile：workflow-first-slice／6／5精确对应m2-resources，minimal-capability-assembly／8／7精确对应m5-agent；缺失、未知或错pair拒绝，不由browser或journal target指定，不OR接纳两个值。Send复用原liveWorkspace前后GET的可信结果，并将唯一期望传到原association／workflowReceipt；原key调查复用原post-GET当前权限步骤的同目标WorkspaceView，传到同一receipt校验。所有原identity／grant／workspace／epoch与candidate、key、digest、next-version／revision关联保持，旧cold epoch仍只调查、不恢复发送权；不新增GET、持久字段、Store DDL／meta或迁移，旧行字节不改，M1／006／008原owner不变。当前Host owner独占必要三个journal源及其原fixture／专用测试；父持有实际产品，禁止本代理Go／build／起停／Apply／clear。

最小验证差集为6/5→m2及8/7→m5的热发送和原key冷调查正例、profile互换／nil／未知／缺元信息／错pair及原key／candidate／digest／next-version错配拒绝；修正原8/7 synthetic response误造m2的fixture并复验受影响原8kind发送／cold父。原49／40／31只按未变化子范围复用，不把旧31整体倒签此修复。66本机LIST503尚未实际getOp，仍是独立未闭门；本映射修复不能宣告它或真实正式值读回已通过。原INV01–21／VI／VII逐项核对不变，具体当前证据及父执行结果归tasks／R90。

### T064原ControlPipe成功交付后idle取消的唯一TEST差集

FR032／FR035、SC018／SC021及T064／V036的普通入口依赖同一原受保护ControlPipe可在真实结束后复用。原operator的15秒context只限制逻辑等待，不承诺到时即释放native IO；CancelIoEx后仍须原GetOverlappedResult实际join，unknown保原root／占额。旧落盘server-connect长等待不能唯一归因为忘设deadline，也不能以return超时、Close管道、换instance或预借身份绕过。由当前Host owner只新增原`internal/installation/client_bootstrap_windows_test.go`中的`TestClientBootstrapIdleDeadlineAfterConfirmedDeliveryReusesFirstInstance`，父负责首actual；本阶段不修生产代码、不起Host或独立Native读回。

复用原bootstrapFixture／bootstrapPipe／bootstrapServe：零idle前缀，同一FIRST_INSTANCE先完成mode6、ACK2→3→4、原Serve实际返回与客户端一次已知Close及pending=0；下一Serve没有客户端，沿原fixture较早4秒caller自然deadline，原5秒观察只等实际return并核server-connect／deadline，未返回不能Close再签join。原管道不替换；同名第二FIRST_INSTANCE仍须拒绝，再用不同nonce完成下一mode6及原TLS／DB身份正控、pending归零和首次尾。原对端为明确RAW TEST peer，不冒production Receiver或separate-process身份证明。只这一可判别差集：失败先核实际阶段与unknown；通过也不排除旧34分钟异常，确需20前置idle或production Receiver差集时再据证据承接，不先机械扩大。

原32取消顺序／400立即复用及全部ACK、nonce、权限负例不改不重跑；当前直接生产／测试依赖、九生成输入及固定runner按实际dirty字节定向pin，已有81资格只按相关声明复用，不宣称全仓复现。父首轮只读独占lease探针实际Dispose后才原离线runner，资源拒绝记录Go0、不自动循环；原INV01–21与VI／VII核对继续适用，尤保当前身份、无新权限或业务写、秘密不落日志、实际join／unknown与首次Close。此TEST结果不代真实Run／Apply／正式资源值或T064完成。

### T064独立Native consumer（CLI侧校验）

FR033／SC019、T064／V036原“独立CLI正式读回”要求另一consumer核正式版本，不代表本批批准新增产品CLI参数。实际旧client仅有resource-apply、text record及Workflow只读命令，没有getResourceVersion产品命令；不能用TextRecordView／旧text digest冒ResourceVersion，也不新增resource-get/version或通用转发。由Host当前owner只准备原T064合成检验接缝：沿既有clientnative.Connection、原受保护pipe／当前身份与workspace.read，只消费生成getResourceVersion的固定GET及原ResourceVersion，保原session首次End／Close与unknown规则；不prepare、保存、Run、Apply、重试或直接读DB，不改产品CLI、旧client／WB包、API或Expected。

父在真实UI44形成formal-cli-observation-r1.json之后才授权该接缝实际执行；观察文件只提供原公开七字段关联及title／body的UTF-8视图诊断hash，后者明确不是Host合同digest或Expected。独立consumer在内存中解码、校验生成schema及完整resource／manifest摘要，核scope、id／正式version及七字段关联，再比较同编码的视图hash；不落正文、完整stdout、凭据或秘密。只输出有界元信息与真实读／首次结束结果，缺失输入或错关联拒绝，不以GET成功代用户接受；实际执行和本门仍未验证，产品CLI命令缺失如实保留。该技术承接不扩业务／权限／验收目标，原INV01–21及当前调用／未知尾约束继续适用。

### 当前相容生成物的必要机械修正

T059消费的current4be官方Go binding在真实build暴露`AssemblyAgentOperationViewFailure` type／enum标识碰撞；只在原`tests/fixtures/generate_protocol.py`与直接专用测试实现确定、有界的避撞规则，并由原官方生成链产新binding／compatibility，schema／wire／权限／业务语义不动，不手改generated或以overlay／旧SDK替换。父新child独占生成器／专用测试及原输出，本owner只同步003文档；新原件须原validator与相应编译、WB机械接收／明确新候选／独立receiver后才续相容构建，旧本片49／40／31及127／48按真实无变化闭包复用，不重跑无关业务矩阵。

### T064正式资源种子的最小测试接缝

本轮新合法固定包独立收件后，原`tests/assembly`公共owner fixture缺少“只初始化三项资源后已知关闭，留给真正Workbench消费”的单独入口。仅新增`tests/assembly/workbench_workflow_seed_windows_test.go`及显式`-workbench-workflow-seed-root`：参数缺省skip、非绝对／非canonical／已存在根拒绝，不扫描／复用默认数据。复用原assemblyWorkflowOperator受保护pipe／当前授权、原InitializeAssembly／CreateWorkspace profile与OpenOwner，以及assemblyWorkflowResource的ReadSnapshot→PreviewResource(create-resource)→CommitRecord→ReadRecord；实际确认8/7。只生成source-ready（title为名称，body `{id,facts:[两条合成事实]}`）、source-missing（同shape但facts为空）及独立现存target，资源id／version／digest均由原Host事实返回到本次非敏感manifest；不从SQL补种、不造资料或权限，不保存Workflow定义／组成／包准入／prepare／Run／候选Apply。新grant只限本安装的合成owner和该区已有动作，不把角色／profile当execute授权。

该seed仅为FR033／SC019、T064／V036的新真实Workbench前提；不是业务通过。只有原ShutdownWorkspaces／CheckShutdownReady／Store.Close首次已知后，才发布已知完成的seed manifest供后续新normal Host使用；任一未知保原根／状态，不重Close／重试。受控manifest不含bearer、ticket、配对码、CSRF或handle。独立新journal和实际普通Web安全入口仍走原CLI strict v2及原配对／boot，由父指定的新浏览器space消费且去票据后才观察。INV01–21及VI/VII原逐项检查继续适用：不新增权限／业务状态／运行池或API，不自动运行、不泄漏秘密、只新合成根且保真实尾，旧数据与工件不迁移。实际seed执行、当前新Host／CLI构建及真实UI／CLI读回仍须分别留原输入与结果，不以本测试代Run／Apply／SC验收。

### 需求映射、次序与必须复验差集

| 已批需求 | 设计／工作单元 | 新最小可证伪门（均未运行） |
| --- | --- | --- |
| US9／FR032／SC018 | 有限schema→profile/action/current identity门→typed Connection接线 | 8/7真实选择／准入／组成／准备／分层状态；6/5仅原业务可达，M1不扩权；未知profile／路径／字段／权限拒绝 |
| FR033／SC019 | 原definition/Run精确请求→原resource Apply | 新固定输入真实ready＋missing、独立Apply及正式读回；保存≠执行≠Apply，GET与刷新／HMR零变更；不把006原次数再机械重跑 |
| FR015／FR034／SC020 | metadata2 codec→原Store双解码／consume→3本地动作 | 8kind原key／摘要、写失败／满额POST0、同key错输入拒绝；普通完整cold重开可调查不可重发；旧v1字节／handle和损坏行fail-closed；跨区／主体／Host／epoch／撤权／迟到负例；cancel／遮蔽拒清，已确认Apply清一条其他行守恒 |
| FR035／SC021 | S/L截止及实际资源尾→新明确包接收→真实浏览器＋独立CLI组合 | 超5/10s仍可交付且不改原观察语义；全量remaining约束及到期只调查，旧迟到丢弃；新normal/tag受影响分支、安全矩阵、尾与双域容量／B继续；固定同输入生产组合，不代外部rights／真人接受 |

实施时从原固定离线runner及既有fixture选受影响normal/tag父，按实际源码／参与dirty输入和产品版本定向冻结；这里不猜不存在的参数／父名，不新建driver或默认启动helper。复用006 T001–024及008 T016原业务结论须核相同契约／原输入适用性；本次改变bridge/profile/cold/budget/view与生成接收必须新验，不把旧CLI、组件或健康检查当真实Workbench。原未闭003 T056–058、008三域／第二引擎、旧安全失败与延期不被新增任务勾选或纳成本片额外前置。新首失败保原码／输入／unknown；只在相关代码或可判别观察变化后复验，不回滚合法新SHA。

### 宪章逐项核对（设计符合性，不是运行通过）

| 原原则 | 本设计证据／边界 |
| --- | --- |
| INV01 | Host原DB／提交owner唯一，journal仅元信息，WB只UI缓存 |
| INV02 | typed动作与row稳定installation/tenant/principal/workspace，installation动作不造区 |
| INV03 | 每次当前Connection身份＋明确目标／当前权限，非全局当前区 |
| INV04 | 路径／名称不进Web业务身份；不改原稳定id |
| INV05 | 不复制数据／凭据／执行权，cold行仅调查 |
| INV06 | GET／inspect零prepare／迁移／业务；显式open例外只原008 |
| INV07 | 未知profile／损坏行／旧reader v2拒绝，不补库降级 |
| INV08 | 原Store真实排他与物理尾沿用，新增cold／竞争须复验 |
| INV09 | 保存／准入／组成／准备／执行分层，不以accepted确认保存 |
| INV10 | 发出前durable原key、unknown／404不回滚、不重发／自动清 |
| INV11 | 原candidate/base及精确来源／目标／engine，不自动rebase |
| INV12 | receipt与projection/delivery/physical分轴，清理失败不倒退提交 |
| INV13 | Apply仍原对象／manifest摘要与正式提交事务 |
| INV14 | 不许诺断电硬件原子性，持久unknown保留／冻结 |
| INV15 | S/L等待不改Run／IO／worker实际结束语义 |
| INV16 | 不用超时／页面截止／DELETE线索宣称锁与资源排空 |
| INV17 | 切页／断连不cancel，cancel独立当前workspace.run.cancel |
| INV18 | 旧row／epoch／结果不授权，逐动作当前权限与依赖重核 |
| INV19 | 原安装总预算／在途／Store4096及B隔离不扩大 |
| INV20 | bearer／路径／MAC key／正文不入browser clue或日志 |
| INV21 | 不宣称native过程或本机目录是OS沙箱 |
| VI四层／VII独立引擎 | 当前跨区访问及局部故障沿原owner，共享unknown如实影响；独立CLI／Host不依赖React，其他领域明确unavailable |

风险：新增metadata双解码、按请求write截止与非TextPage冷调查是实际实现差集，不能仅加action表或改三处profile字符串。恢复策略是拒绝新准入并保原key／尾，不删旧行、不降级v1／旧包、不迁移用户数据；代码／构建／实际运行沿唯一授权与两端实际边界；本段保设计风险，限定进展及未闭门只见tasks，不以设计阶段旧状态覆盖后续实施。

<a id="persistent-shell-lifecycle"></a>
## 持久工作台壳：分层生命周期设计

承接[已批准US8／FR-028–031／SC-014–017](<spec.md#persistent-shell-lifecycle>)及[唯一批准](<../../.specify/memory/authorization.md#003-persistent-shell-spec-20261106>)；后续[本次tasks／只读analyze授权](<../../.specify/memory/authorization.md#003-persistent-shell-tasks-20261106>)当时允许形成[Host T052–T058／V027–V031](<tasks.md#persistent-shell-lifecycle>)；后续实施只沿[对应授权](<../../.specify/memory/authorization.md#003-persistent-shell-implementation-20261106>)。下文已部署的16动作／v1页面合同仍描述原产品输入，新设计不能反签旧包或旧证据。替换的是同范围导航必退整个Document的耦合，不是当前授权、租约、journal或Host正式事实。[Workbench同名生命周期设计](<../../../aboard-workbench/specs/001-workbench-m6-ui/plan.md#persistent-shell-lifecycle>)已同步，任务分别由两仓原owner承接；文档对齐不是已完成双端接线的声明。

### 生命周期与事实归属

| 对象／owner | 存活、隐藏与结束 | 不能承担的责任 |
| --- | --- | --- |
| Document／Workbench页外owner | 每真实load一次初始化、一个React根／router／主题；同Document路由只改可见视图。pagehide、退出、核心reload不可逆截止；BFCache不复活。 | React重挂载、route／tab id不充当认证；不持Host bearer。 |
| Web租约／原Go Handler | 沿原pair／boot、token、pageId、CSRF及原TTL；同范围切页不boot，真实新load才轮换。 | 壳常驻不续TTL；浏览器关页不证明Host会话已撤销。 |
| 活动作用域binding／Go窄桥＋Workbench捕获对象 | 一个Document租约下至多一个活动工作区binding；跨区、当前身份／Host／grant／epoch失效时不可逆截止，返回原A也新建而非复用。 | binding仅关联原显式scope，不是新授权、全局当前区或Host业务代际；不改公开scope的五字段。 |
| 产品视图／Workbench | 同范围已打开页签保留组件或独立view-state；隐藏暂停动作入口，释放组件不自动删稿。关闭后旧view实例不可复用，前后退只使用locator。 | 隐藏视图的回调不能驱动前台，URL／历史不携活凭据、候选、正文或授权。 |
| 易失草稿／Workbench | Document内按installation／principal／workspace／resource／draft实例隔离，另记来源epoch／base；同范围切页保稿。 | 草稿不是当前正式值或可提交candidate，不持confirmationHandle／Attempt；不落浏览器持久正文或离线队列。 |
| 查询结果／预览能力／原consumer＋native | 查询显示须匹配捕获的load／binding／view／request及当前权限；预览和确认／清理仍由原TextPage／journal核原精确关联。 | 清查询缓存不清journal；壳、草稿或历史不能重新mint旧能力。 |
| 调查线索／原journal；正式业务／Host | 原U／Q、key、容量和正常cold规则保持；accepted／committed／drained及unknown由Host与实际资源尾决定。 | 视图、路由、binding截止不回滚业务、不释放锁、不删除线索或伪造排空。 |

作用域比较保原installation／principal／sessionGeneration／workspace／openEpoch五轴，tenant、活Host、grantVersion与native连接另核当前Context；UI仅缓存显示，不自行补公开字段或创造授权版本。新主体／安装／显式退出清原敏感显示、查询和易失稿；按[2026-11-09草稿边界明确选择](<../../.specify/memory/authorization.md#003-persistent-shell-terminal-draft-20261109>)，同一有效Document内同主体临时失去范围准入的原稿只可在不可见原分区隔离，不展示正文或存在性；整个旧Document永久截止时允许清内存稿，新load不继承，不为保稿恢复失效能力。两层分别取证，终止清稿不代有效Document内范围隔离；原grant／Host同壳dirty、迟到、Q及实际首尾义务不变。恢复访问后先核当前授权，稿显示为待复核；用户重新读取当前正式基线、决定保留编辑并新预览，不能静默覆盖稿、升级base或把旧epoch稿当已确认候选。内存不够时拒绝新编辑／页签并提示处理既有稿，不静默淘汰dirty稿，不新设无界恢复缓存。

**安装／主体固定身份澄清（2026-11-09）**：按[本次明确选择](<../../.specify/memory/authorization.md#003-persistent-shell-fixed-identity-20261109>)，沿原Connection受保护身份与registrationIdentityMatches固定校验，不增加热切身份入口。原技术假设“安装／主体也必须在旧连接、同Document／根及dirty弹窗中换值”撤出；旧连接身份不符必须拒绝、截止旧能力，不能通过注入Context证明新身份已被接纳。独立授权的新会话才承接不同安装／主体，验证旧敏感显示／稿清除、新身份隔离、旧回调／响应及旧能力拒绝、原Q／key守恒与当前权调查；新Document本身不是这些结论的证据。会话代次／工作区／epoch、grant及Host原同壳迟到／dirty门保持。复用已验C1／C2、并发409、容量429、CLI基线、grant与Host替换的原适用输入，不把它们改签为安装／主体通过；后两轴真实差集仍未验。

本次设计核对宪章：I保Host唯一事实owner及明确身份；II只走既有显式进入，不初始化／修复；III不改预览／确认、基线或receipt；IV首次尾及unknown不洗白；V固定原身份、每操作当前鉴权且不扩大秘密暴露；VI新会话不得继承原数据／权限；VII沿独立Go／普通客户端，不新增平台或依赖。

### 导航、私有作用域接缝与截止顺序

- **同范围导航**：复用原router和页外owner，目标仅由有限产品路径／已有视图注册表解析；新增持久壳路径不再调用整页assign或Document retire。初次bootstrap仍先同步清材料再启动；后续路由不再次消费材料。URL变化不重新捕获load凭据，初次cleanHref只作启动来源，不以每次pathname改变判新Document。服务端页面fallback仍只有限产品路径，API／未知路径不被SPA吞掉。
- **dirty与view**：关闭dirty页签／需要丢稿的可取消导航先确认意图，取消不截止原有效binding；普通切页不丢稿、不弹强制丢稿框。确认后才停该view准入、移除其显示／稿并释放组件。隐藏页保原view-state但不可触发新的preview／confirm／clear；异步结果只更新仍存活且匹配的原视图，不写当前另一页。被动撤权与真正离开Document直接截止，不等dirty对话框；对话框的旧确认回调也须重新核view／binding。
- **不是只改router**：当前Go `openWebPage`把TextPage绑定整份页面Lifetime；`TextSession.Confirm`按精确TextPage／原handle核对。若只保React根并清前端缓存，同Document旧handle仍可能匹配原native页。目标设计在原窄桥内增加独立、不可逆的scope-binding见证，组合条件为原Web租约存活且该binding仍current；不通过boot伪造每次换区，不重新pair，不将前端计数当native退休证据。
- **有界私有协议设计**：两端随新固定包匹配引入私有bridge envelope v2，保原三条HTTP入口、16个原业务／控制动作语义和公开Host协议不变，仅新增一个`activateScope`生命周期动作；不增加HTTP代理或任意方法入口。boot只建立Document租约，工作区动作另携服务端发行的opaque `bindingId`及原精确scope，响应回显该id；关联字段不写公开DTO／journal schema。context／列可见区／显式选区及exit各守原无scope或明确目标语义，不能借免binding调用preview／confirm／clear。未知版本／缺字段／旧id拒绝，不能静默按v1解码或降级；现有v1包／原binary只保持其原证据含义，不作为新产品失败fallback。v2是待实施私有接缝，不是此刻已发布协议。
- **换区提交点**：用户明确选择不同范围后，前端先封住原binding及其所有view动作／结果，保隔离稿；仅原公共前置／UI兼容性检查允许且已取得合法目标scope时，以原租约和预期旧bindingId请求`activateScope`，初次选择显式声明无旧binding。前置阻断只记该层拒绝，未进入切换不能声称native已退休或ValidateScope已失败。服务端短锁核租约与预期代次，先不可逆退休旧binding／原热页关联，再离锁通过原Connection核目标当前身份、授权、实际openEpoch；最终短锁重核租约／竞争／截止后才发布唯一新binding及session-owned TextPage。该动作仅生命周期和必要只读核验，不open／close／preview／save／清Q；目标closed／无权／不支持明确不可用，显式open仍走原用户选择和真实前置，成功后另建立其新binding。
- **失败／竞争**：按[目标拒绝层级批准](<../../.specify/memory/authorization.md#003-persistent-shell-target-refusal-layers-20261109>)分开验证公共前置／UI拒绝与实际进入activateScope后的失败；不绕过原检查或伪造scope制造后置路径，grant失current的整页403单列，不代目标拒绝。并发激活仅预期旧binding匹配者可推进，后者拒绝，不抢租约。实际切换中的target校验失败、响应丢失或当前性未知均不恢复已退休旧binding／旧handle；界面不可用，保稿和线索，提示用户显式恢复入口，不自动再次activate／boot／确认。跨区返回A也是新binding；同有效scope的页签切换不发activate。失效只能从当前Context得到可证事实；离线不能保证立即获知外部撤权，一旦获知立即隐藏／截止，所有实际请求仍由Host当前授权兜底，不宣称瞬时全局撤销。
- **原资源边界**：binding热页只复用原TextSession、原不可逆Lifetime见证和退休清理路径，Document与binding见证分开，不能用一个Retire顺带终止整个壳。保原8在途／16页面及至多一个待退休旧关联，旧请求／未知尾计额，忙或满额拒绝激活，不扩队列／额度或新worker；原动作真正返回后才可回收其已退休热关联。退休只清内存，不写U／Q／MAC／N／key／Attempt，不将Current=false当已退休。短锁不跨Host／journal IO或join，沿原锁序及首结束缓存。
- **逐动作／交付**：发动作时捕获不可变load、bindingId、scope、view实例、requestId、candidate／base；发出前、native准入及发布前、UI落结果前各守自己的当前性。旧binding的迟到回调不能在新范围重新发动作；已在截止前取得原准入的请求保原在途归属，不能倒称零发送或因切页断言回滚。边界后禁止新准入与旧结果入新视图，不承诺撤回已缓冲字节。Abort只取消可取消的只读等待，不能证明accepted终止或原物理尾已释放。

### 结束、升级与未来动态页面

- **退出／关闭分离**：关页签只处理本地view／稿；pagehide截止整load；显式exit立即截止本客户端所有binding／页，清敏感易失状态，再原End一次，Host确认才显示已撤销，否则待确认。workspace close必须用户明确调用原真实close／排空；accepted不因任一UI事件取消，原key调查与独立CLI继续原授权语义。入口／进程／IO的首次End／Close／Wait／EOF各用原owner证据，不把unmount、setState、超时或socket闲当known。
- **三条更新通道**：正式壳升级只接纳新固定Package＋独立Expected／Source／License，再明确重新载入；无生产源码监听／JS注入或活对象热迁移。开发叶UI／CSS仍零boot／零自动业务，bootstrap／权限／transport／binding核心变化full reload并每新load一次boot，不用hot.data复活能力。未来声明仅受控renderer／受支持版本／已授正式能力；未知声明、动作或依赖明确unavailable，局部ErrorBoundary不拆退出／调查壳，共同认证失效时入口如实受限。
- **声明／插件换代只留接缝**：真实消费者所在功能以后绑定声明版本、provider／package／generation；布局改变不自动授业务权，插件发布／stage失败／排空／unknown仍归原Host runtime。仅受影响view／binding重新核验，旧代结果不可入新代；本轮不引入M4平台、renderer SDK、MCP选择或005任务，也不以mock换代签SC017未来子项通过。

### 两端迁移、验收映射与证据复用

本仓owner负责private binding／TextPage退休、公开协议不漂移及真实资源边界；Workbench owner已在[原plan同名节](<../../../aboard-workbench/specs/001-workbench-m6-ui/plan.md#persistent-shell-lifecycle>)承接Document／route／view／draft与v2消费，具体[WB040–WB047](<../../../aboard-workbench/specs/001-workbench-m6-ui/tasks.md#persistent-shell-lifecycle>)由其原owner维护。CLI只沿Host公共合同，不模拟router、bindingId或浏览器根。Host新任务T052唯一schema／逐动作就绪合同→T053原生binding／CAS→T054及V030组件安全就绪；Workbench可先按WB040准备严格消费，并行WB041／WB042的独立view／draft，WB043实际接线须匹配T052且Host原生安全就绪，不等待Host最终验收。T055／V027只依WB044明确新candidate及T054先做SC014纵切，不依WB047最终包；继以T056／V028、T057／V029协作WB045／WB046补SC015／016，最后T058／V031依WB047明确最终输入独立接收并验SC017／HMR差集，不形成双向最终验收循环。旧全Document证据不改签新壳；本段维护依赖顺序，当前限定组件及实际联合进展只见原tasks，不复制设计时未运行状态。

| 已批准需求／验收 | 最小真实场景与独有观测 | 可复用与必须重验的差集 |
| --- | --- | --- |
| FR028 → SC014 | 新固定包真实浏览器同Document／同根切页、返回与历史；dirty取消／丢弃、仅关含未确认操作的页签。分别观察导航与用户清理时段，切页pair／boot／activateScope／open／close／preview／confirm／clear／正式写入增量全0，原稿布局及Q保持。 | 旧全Document导航不证明此项；新增view保留与取消不截止须新验。 |
| FR029 → SC015 | 原五轴保留；会话代次／工作区／epoch另加grant及Host替换仍同壳不卸载，真实旧响应／回调跨边界及dirty对话框独有门不变。安装／主体核旧壳身份漂移拒绝，并在独立授权新会话核敏感稿清除、隔离、旧能力／迟到拒绝及原key守恒。A→B→A、close／reopen及CLI改base后显式重读／新预览保持。 | 原当前鉴权、receipt算法及已验互补业务仅按原适用输入复用；安装／主体真实新会话差集未验，不能以新Document／unmount或注入Context代证；壳内binding退休、并发activate、目标失败／unknown不恢复及隐藏页旧callback仍须实际证据。 |
| FR030 → SC016 | 区分新load／BFCache／复制标签／核心reload与同Document导航；按[浏览器真实返回分支批准](<../../.specify/memory/authorization.md#003-persistent-shell-bfcache-browser-branch-20261109>)保持no-store／安全策略：真实恢复核原Document／对象／能力不复活，未入缓存记录原因并核真正新load一次boot及旧能力拒绝，两分支不互称通过。真实accepted pending时切页、关tab、断连／会话到期／退出，核原key、A锁／B和独立CLI、实际drain、退出confirmed／unconfirmed及各资源首尾。 | 复用原Host受理／排空和cold算法；新持久壳下的错配／失效／无自动业务必须补实际闭环，不强制缓存或伪造事件，未发生的恢复分支不签阳性。原故障／次数／unknown不减，不重做无关4096容量／全历史父。 |
| FR031 → SC017及原SC013 | 新受控生产包在无源码服务时完成SC014＋原保存／CLI读回；开发叶／核心两分支与v2安全父，新包旧／未知schema拒绝、局部不支持保壳。 | 旧包／r2 receipt／R80／R83／R84只签原输入，不能改pin当新壳已验。未来真实声明／插件消费者在所属功能另验，不是本轮或旧003技术收口新前置。 |

推进顺序为两端文档与私有schema对齐→最小同范围真实导航／dirty场景→scope退休／旧响应／并发负例→真实accepted与退出／原key闭环→固定新生产包和开发HMR差集。全程只独立合成输入；具体测试入口、当前dirty依赖、normal／tag独有分支及产物指纹在实际实施时按delta核定，不在文档阶段预签通过、重建旧包或重跑现有业务。宪章核对：Host仍唯一事实／授权owner，客户端关联不是权限；候选确认与journal不变；截止不替代真实排空；秘密不进浏览器；Go独立、无新依赖或第二平台；新场景与旧证据分轴；本轮严格止于获批文档范围。

<a id="local-development"></a>
## 开发前门与当前交付接收（2026-11-05，设计；运行状态只见tasks）

来源为[US7／FR-027／SC-013](<spec.md#local-development>)及[本轮批准](<../../.specify/memory/authorization.md#003-dev-frontdoor-20261105>)。本节只增加开发载体；普通应用合同、正式静态交付、业务版本与原安全/次数义务不变。

### 两种载体、同一业务owner

- 正式模式继续由`StartPackagedWebBridge`加载真实Package、独立Expected及owned静态字节，生产CLI配置v2／`localWebReady`输出保持严格；不引入Node，不关闭原CSP/资源校验，不以空Package或expected=nil绕过。
- 当前载体按[Go前门明确选择](<../../.specify/memory/authorization.md#go-development-frontdoor-20261105>)：Go绑定配置中精确的回环publicOrigin，三条原POST `/bridge/v1/pair`、`/bridge/v1/boot`、`/bridge/v1/actions`直接调用原Handler／TextSession／journal／Connection，不经Vite。原API-only构造仅保组件／历史子范围，不作为新CLI的隐式fallback。生产静态Package／Expected／CSP入口不改。
- 另配置精确、不同的回环sourceOrigin作为唯一Vite资产来源，两origin均无userinfo/path/query/fragment/非canonical端口；不从浏览器、环境或转发头选择target。Go核浏览器authority／Origin／Fetch Metadata，资产仅受控`/app/`产品HTML、src／node_modules开发模块、Vite／React refresh和必要HMR路径；拒`/v1`、旧join、任意URL／文件、变形路径及其它业务代理。只有必要t／v／import／direct等有界模块query可进来源，API原无query规则不变。
- Vite只拥有HTML转换／模块／CSS／Fast Refresh／HMR，不承担Host API或秘密。Go对资产／WS忽略浏览器自动附带的环境Cookie，并在固定上游Rewrite中逐键不区分大小写剥离，既不授权也不交付Vite；仍拒Auth／Web token／CSRF／Forwarded系列和内部marker，再仅设置来源Host与`X-Aboard-Dev-Source: go-frontdoor-v1`，保原Origin／Fetch Metadata。2026-11-10用户实际普通窗口503／隐私窗口正常、无Cookie资源200／仅附合成Cookie即503，证实旧“见Cookie即拒资产”技术假设不兼容Cookie不按端口隔离的浏览器行为；本修正沿原T069／T071及V040／V043，不改业务API的Cookie-only拒绝、认证／CSRF／Origin／Metadata，不改来源端拒Cookie或Set-Cookie规则；source端核精确source authority、该角色marker及public Origin，三条API全404。marker不是秘密或业务授权，只防普通浏览器直接访问／Vite fallback绕开Go前门；HMR真实token仍由原Vite门核。WS client端口指向publicOrigin，无CORS／LAN／fs放宽或第二HMR／产品进程平台。原生WebSocket握手按实际浏览器形态核：三个Sec-Fetch头仅允许全缺或全精确，出现任一则三者必须齐全且正确；partial／错误／重复仍拒，HTTP资产及业务API原Metadata规则不改，也不补造浏览器头。Origin／Host／token／Key／version／protocol仍全核。代理不实现压缩协商，转WS上游前删除扩展offer，101响应仍拒任何扩展；不放宽错误Accept／protocol或假101。该小差集以真实Chrome握手观察为依据，先纯负例再原冷首门，不以synthetic探针代HMR通过。
- Cookie修复只另建、固定SHA校验开发专用Go client，普通client／Host原pins及旧镜像不变，不通过覆盖旧包或改任意路径选择器交付。当前固定Go／Sonic组合使新开发镜像产生与自有helper相同的单条冻结初始化提示：无服务的原命令探针已确认，首实际同时给出sessionConfirmed=true、processClean=true、diagnosticClean=false。仅此已核新开发镜像允许诊断为空或精确完整的一条既有`sonicFallbackDiagnostic`；重复、截断、其它文本、额外错误、overflow一律拒绝，原session与原process结果仍独立必须known成功，普通client／Host／source诊断仍严格空。新产物必须补真实带合成Cookie的页面／业务／HMR及原尾，不以本允许项或旧完成记录代证。

- 2026-11-10真实源码白屏的定向修正：公开前端模块`/app/src/bridge/provider-secret.ts`只是浏览器请求／响应验证代码，不包含凭据值；其固定来源返回JS200，而Go前门因文件名含secret返回503，阻断整个模块图。仅将这一已读公开模块的精确路径纳入开发资产，不将secret／credential目录或其它文件普遍放行；原路径编码／query／Origin／Metadata／Cookie剥离／API认证与source实路径围栏不变。验收须用当前真实源码的清洁URL只读渲染，不能只用旧合成副本或main.tsx的HTTP200代证。

### 显式启动与生命周期

- 新产品开发CLI仍`workbench-dev --config <path>`，当前strict version2仅`version`、`connectionConfig`、`journalRoot`、`publicOrigin`、`sourceOrigin`；拒旧v1及未知字段，不收package/browser/profile，不默认退回旧Vite业务代理。journal与安装／工作区仍仅原明确合成输入，不自动初始化或修复真实数据。生产`workbench`的v2配置是另一严格grammar，不混用。
- `localWebGoReady`在Go实际绑定public listener并开始服务后单次输出`{event:localWebGoReady,url,sourceOrigin,pairingCode}`，url为publicOrigin的`/app/index.html`；private配对码只在可信交互sink，不入Vite、URL／普通日志。sourceOrigin不是API目标。Workbench明确`--public-origin <Go>`／`--source-origin <Vite>`启动来源，先保两条命令；源码来源可尚未运行，失联明确503，不发现新target或mock。半写不退款／重跑Run。旧ready仅历史组件输入，非新载体声明。
- `launcher`保原run/End/Close/first-end缓存，通过私有捕获式start factory共享生命周期；生产wrapper捕获真实包输入，开发wrapper捕获已验证Origin，不向生产传空TrustedPackageInput。HTTP请求/Body、TextPage/Store、Connection/Host仍各守原owner，page关/开发服务重启不取消accepted业务。原Bridge.Close以Shutdown、Serve结束及各自真实尾判定，不新增失败后Close／kill／重复End补救使unknown变known。
- UI叶组件/CSS可热更新而不pair/boot/confirm/clear；bootstrap、transport、权限/业务状态核心模块采用full reload，每load恰一次boot。React树外load单例/根拥有者、防StrictMode重复启动、captured凭据/BFCache围栏由Workbench原owner实现；不从热数据恢复确认或清理能力，不自动发送、刷新凭据或回放业务。

### 资产／WebSocket的原始资源尾

新增`clientbridge.NewDevelopmentAssetProxy(publicOrigin,sourceOrigin)`，只与原BridgeSession组合，不另建业务／授权／全局root。`ServeHTTP`资产流式转发，`Cutoff`截止新准入并取消已有来源请求／连接，`Close(ctx)`只一次缓存首结果并核全部请求／Body／TCP及WS双向copy结束；ctx复用原Bridge Close的5秒边界，不增deadline、不用失败后重Close或kill补救。API仍原8在途；新资产／HMR独立64活跃上限，不占业务准入，也不因失败加额。上限不是准入判据本身：未捆绑开发模块按模块逐个请求，实测单标签冷加载重叠约56个模块请求，按生产资源假设定的少数槽位会拒绝超出的模块、断开ESM import链并让页面根本不挂载（真实Firefox表现为`TypeError: … resolveDispatcher() is null`，以及「不允许的MIME类型text/plain」，因为拒绝响应是固定`text/plain; charset=utf-8`+`nosniff`的503）。因此已通过原严格grammar的资产请求在超出活跃上限时**有界等待空槽**再准入，等待继承原API写deadline余量内的5秒、每次请求至多等待一次、不重试、不扩额；等待期遇Cutoff/fenced/请求取消/超时一律落回固定503。多标签同时打开不再互相饿死。Header仍16KiB界，流式定内存，生产包字节上限不冒称未捆绑开发模块的同一语义。开发资产的缓存身份与准入分开处理：每轮启动都由`mkdtemp`新建优化器目录，而Vite把`/app/node_modules`下被改写的包源码标为`immutable`且正文内嵌那一轮的绝对目录，持久profile跨重启复用后会在一个文档里装进两轮目录的React（同上`resolveDispatcher() is null`）。因此只有`/app/node_modules/.vite-aboard-<leaf>/`下自带运行身份的预打包依赖保持`immutable`，其余开发资产响应改`no-cache`（保留ETag，重验304），并在每个成功文档响应加`Clear-Site-Data: "cache"`清除上一轮写成一年有效的旧条目；不改`mkdtemp`语义、不删旧目录、不动`/bridge/`业务header。启动器显示的「已就绪」只表示helper把清洁地址交给系统浏览器，页面是否仍持有有效一次性令牌是客户端独占事实。因此由`clientbridge.Handler.WebSessionFacts()`只读暴露聚合事实（是否有有效令牌、页数、轮换次数、最近一次通过授权的时刻、是否已撤销），不含token／code／csrf／pageId；客户端以独立`webSession`行（≤512字节，仅变化或每60秒）上报，helper把它转成`component="page"`的显示事件，启动器以独立`pageSession`字段显示，**永不进组件行、不改run状态、不gate打开工作台**；页面接入结束只由本轮结束推断为`lost`，未接入过的轮保持`absent`，不把浏览器列为受管服务、不重发接入材料、不自动重试。

优先Go1.27标准ReverseProxy，固定Transport禁环境proxy／自动redirect，Source错误只固定unavailable；保来源dev CSP／nonce，不接Set-Cookie／跨源授权／任意Location，不扩大生产CSP。Hijack／后端Body必须在原生资源出现时立即纳入原owner，所有路径首Close缓存；保原bufio预读。该版ReverseProxy出首copy错误即可返回，不能以handler返回或Shutdown当排空：通过双方WriterTo封装明确观测两方向copy终止（隐藏会在copy后产生额外未归属I/O的half-close），并与请求返回／实际Close结果共同判尾。取消／错误／部分构造也必须保资源和unknown，测试包括单侧阻塞／失败，不仅健康echo。响应commit前仅固定503，commit后只abort／断流，不再改状态或追加private错误；标准ErrAbortHandler不得被吞成成功。Close只对本proxy仍在途的下游写通过ResponseController设置立即deadline以中断慢读，不延长请求时限；不支持／结束未证就unknown保槽。late Dial在打开socket前纳owner计数，已截止的新dial拒绝，已准入后晚返回的连接仍归原owner首次Close；不能漏到计数以外。

native／CLI／集成与新资产proxy、Workbench开发源／对应测试按实际独立写集协调；接口变化仅停相关集成，不申请全仓许可。实现新增T047／V024承接资源／安全门，原T046／V022承接cold/HMR／真实业务，既有生产和负例／次数保持。具体实现与实际证据不由本段预签。

### Workbench原owner接缝交回（接口说明，不代接收或运行）

先修业务consumer：合法committed＋完整receipt不以deliveryId为前置；保留明确确认／原key调查，清理只由用户操作发送`{confirmationHandle,clear:true}`，移除自动ACK effect。bootstrap／凭据／权限核心full reload，页面固定捕获本load材料；不从HMR data恢复发送或清理能力。

Host开发入口的显式调用及配置形状如下；路径仅示意，使用独立合成安装／journal，不选择真实业务库：

```text
aboard-client.exe workbench-dev --config <trusted-development-config.json>
{"version":2,"connectionConfig":"E:\\synthetic-dev\\connection.json","journalRoot":"E:\\synthetic-dev\\journal","publicOrigin":"http://127.0.0.1:43122","sourceOrigin":"http://127.0.0.1:43123"}
```

由可信sink读取单次`localWebGoReady`：`url`给浏览器，sourceOrigin仅固定资产来源，配对码只交互输入，不入URL／日志／材料。Workbench使用`pnpm dev --public-origin <Go> --source-origin <Vite>`，自己的source端口strictPort；source不消费含码ready、不代理三API。业务fetch仍同源且`credentials:'omit'`，不向资产／HMR发送Web凭据；Go只给固定source补内部角色marker与source Host。Vite生成的HMR公开host／clientPort必须指向Go；direct fallback无法提供marker，不能成为第二入口。无通用proxy／LAN／CORS通配或Node Host bearer。

Workbench开发命令／固定上游消费方法、叶UI/CSS与核心HMR边界仍由其原plan定义；[本轮双仓授权](<../../.specify/memory/authorization.md#host-coordinated-cold-hmr-20261105>)规定该阶段直接相关的双仓写入边界；当前权限仍只见唯一授权，不将旧批次调度当新前置。仍不自动执行交付材料中的构建／验证脚本。随后同一合成数据验证SC-013的真实浏览器HMR和业务闭环，再独立接收固定生产包；开发源码服务不代生产Source／License／Expected。进度及运行证据只回[tasks](<tasks.md#development-frontdoor-current>)。

源码服务的文件监听另按开发输入定界，不能因Vite root在仓库顶层而遍历交付、日志／证据、specs或技能目录。仅保root本身、`src`／`scripts`子树及当前必要的vite／TypeScript／package／lock四份根配置；这是监听范围，不是HTTP文件授权，原fs.allow／deny、nonce／Origin／source角色与依赖锁不变。复用原正常监听与HMR，不关闭watch、不预热或提高动作／API／总时限。先用纯路径反证和原source边界测试证明源码／配置仍被监听、同名旁路与非开发树被排除，再回原无预热冷门，后验真实CSS／叶UI／核心reload；未实测前不把默认扫描假设改签为唯一性能根因。仍由T046／V022及WB039、原WB008／018–021承接，不新增任务或验收门。

### 固定候选、生成期与物理尾不变量

- `candidate`、`build-candidate`与旧`completion`／`result`分别显式选输入，不查latest、不自举pins／Expected、不执行包脚本或伪造materials／complete／旧receipt。旧selected-v2、三资产模式不放宽；新构建输入按六根文件及src／scripts精确闭包、生成五文件／八Host源与全部旁车／notice前后核验。无源码快照只称当前采样，不以当前字节重签旧包。
- engineering fingerprint、Host content projection、Go MIME规范化的独立Expected分轴；单HTML入口、受支持媒体及静态128项／2MiB单项／8MiB总界保持。构建候选通过不签Source／License／使用权、业务、真人或发行；合法plan／tasks更新不要求恢复旧hash。
- 新冻结consumer核合法committed＋完整receipt及仅用户明确`{confirmationHandle,clear:true}`清理；无deliveryId前置，不把Host降回旧协议。固定生产必须真实浏览器→Host→三独立CLI及首次End／Close／Wait／双EOF，含lazy真实获取、CSP与原鉴权／故障次数；不以开发cold／HMR代生产接收或反之。
- 冷门不人工transformRequest／waitForRequestsIdle预热，不加等待、清旧cache／unknown或改断言。Vite与Playwright独立Node、原Go子进程／stdin／Wait＋双EOF；固定公共Origin、首次不存在才称空的node_modules单层`.vite-*`叶缓存，CLI两Origin及参数拒绝不变。原90秒工作上下文／30秒浏览器动作／12秒first-Close分轴；先在原工作界等waitDone及server.close，再一次物理Close，任一尾缺失保unknown、不重Close／kill。探针只恢复仍匹配本次写入的字节。
- 领域页module-scope lazy仅延后尚未打开领域，保已开页、binding／owner／scope／dirty；局部pending／失败不拆壳、不自动retry，身份／epoch变化及关闭负例保留。不是已证性能根因；模块图变更须独立新生产构建，旧包不改签。
- 生成期只等值规范化词法已证的无插值／转义／换行同目录固定`.js`模板。固定Vite8.3.5预加载辅助仅在形状、作用域、引用均为直接调用且依赖空数组、无逃逸／重赋值成立时消除不可达分支；保lazy import、Promise、错误事件／取消。未知变量URL或前件不符仍由原扫描器拒；原负例／旧资产不动、不加依赖或执行生成包。专用正反例及原资产／生成导入回归后新目录构建；仅build差集不机械重跑未变Go联合。

旧r1／r2输入、失败／unknown、尝试及阶段顺序保存在[原文档案](<archive.md#plan-execution-history-20261108>)；当前包和下一动作只见tasks。

### 所有权、追踪与必须复验差集

- 当前代理负责本仓接缝与集成；接收工具及其原合成测试可作为独立写集明确委派，与本仓真实联合fixture无共享文件；Go准备root／浏览器／DB／端口／进程及尾仍按实际对象串行协调。只读核包或冷失败的委派只提供证据，不代formal analyze或运行。当前代理同时负责本轮Workbench必要源码／开发入口及Host联合fixture，原consumer／Vite的需求设计仍回其Workbench原工件、Host进度仍归本tasks；两仓具体写入按本轮授权，非相关业务不扩围。前门或输入缺口只阻相应门，不冒联合通过。
- 映射US7→FR-027及FR-003–005/008/012–015/018–019/024–026→SC-009–013；沿原T042/T043、V006/008–013/021增加开发入口与新包差集，不重编号或把原未验勾绿。下阶段tasks承接新T044–T046／V022–V023；此处只作依赖顺序，不是任务进度副本。
- delta→影响：新增handler origin/static构造、native/launcher及CLI开发分支、接收schema；复用现行同key去重、receipt、journal清理/重开和原业务fixture，旧受管Edge结果不签新载体。因normal/tag和生产共有构造受影响，须测生产不被放宽、两mode grammar／Origin／authority／Cookie-only／转发头／旧页及容量原负例，并编译/vet normal/tag；不无依据重跑4096满额或历史全部actual。
- 最小实际先合成安装下真实开发CLI→开发Origin的pair/context/preview→confirm→receipt→独立CLI读回与真实退出排空；必须标明实际consumer是否浏览器/Workbench。仅合成HTTP或测试页不签React/HMR。Workbench接缝可用后另验CSS/叶UI实际热更新及核心reload/掉线，依SC-013记录pair/boot/confirm/clear与业务发送观察；正式包最后独立接收再真实组合。未运行、失败、unknown及旧结果复用依据分别在tasks/原证据登记，不以本设计宣告passed。

### 宪章逐原则检查（设计，不代只读analyze或运行）

| 原则 | 本增量设计依据与未闭边界 |
| --- | --- |
| I 身份/正式事实 | Vite/Go入口不写业务库，每动作原Connection当前身份、workspace、epoch；无第二owner。 |
| II 候选/receipt/unknown | 共用预览明确确认、Host同key正式去重、原receipt及原key调查；HMR不得恢复确认/清理或自动重发。 |
| III 资源/实际排空 | 原8请求/16页面/64native、journal配额不改，动态listener显式ready；原first-end/Shutdown及Body/Store/Connection尾不以超时或进程空替代。 |
| IV 授权/秘密 | 仅开发显式publicOrigin例外；精确三API、Host bearer不进Vite/browser，开发代理信任边界明示；生产原安全不放宽。 |
| V 架构/平台 | Go独立单体继续运行，不依赖Node启动；Vite只开发工具链，不引入壳/微服务/依赖或跨平台承诺。 |
| VI 质量/可证明 | 合成数据、独立CLI正式事实、normal/tag及安全差集；HMR/React/固定包联合/用户接受分轴，旧失败保留。 |
| VII 范围/证据 | 当前用户具体方案与双仓窄授权，原spec/plan/tasks及单次有限输入；Workbench仅本冷／HMR闭环必要写，新旧包原核验失败不改判，不发布/改治理。 |

<a id="ordinary-local-web"></a>
## 2. 本地配对、刷新与页面租约

<a id="local-auto-entry"></a>
### 已批准本机一次自动接入（2026-11-06；设计，非运行通过）

承接[规格七项](<spec.md#local-auto-entry>)及[唯一批准](<../../.specify/memory/authorization.md#003-local-auto-entry-20261106>)，沿US1／US6、FR-002–005、SC-003／008／011–012。Jupyter／OpenVSCode只借鉴“可信启动器代首次接入、之后续接”流程：它们的query长期token／Cookie不移植；RFC8252是OAuth native场景，不作为本项目协议。复用本项目原pair状态机及Go／浏览器标准库，不新增OAuth／JWT／认证服务或第三方依赖。

- **固定材料与通道**：原native CLI仍只在可信私有stdout报告一次localWebReady，含原32位lowercasehex／128bit code；Host bearer／native／已兑换Web token不出原边界。体验Launcher先核原canonical127.0.0.1 ready，把同origin路径改为`/app/records`，仅首次OS浏览器打开使用`#aboard-bootstrap=<原code>`。终端正常提示只显示clean地址，不展示cap；只有显式NoBrowser的可信父进程交接／高级手工模式可输出其约定材料，不能作为普通日志落盘或fallback。原120秒／五次格式正确错误／原子一次成功消费不变；服务端pair／boot HTTP仍无query或fragment，普通GET不授权。
- **清理顺序与document所有权**：Workbench首次documentContext／createContextStore捕获initialHref之前，同步严格识别该唯一fragment、转入当前Document模块私有短暂内存并history.replaceState清理当前地址／历史项；然后才构造context、发接入请求和挂载。利用原document WeakMap／started／bootstrapClaimed实现同Document一次启动，不放React effect或重挂载中重发。有效cap优先于旧sessionStorage token并清旧token，走一次原pair；没有cap才沿原stored-token boot或显式手工入口。无效／已消费／未知结果不自动换boot或手工配对，不还cap，不把fragment当任意endpoint／method／scope指令；不在window、DOM、storage或日志保cap。入口采用第一个有副作用的ESM叶依赖同步capture／清理，再按ESM导入列表的深度优先评价顺序进入原应用静态依赖；叶模块不导入应用、transport或storage，挂载前仍核Document／cleanHref／截止状态。首次动态导入方案实际生成了带async callback且跨chunk导出的Vite helper，即使deps为空也不在原局部死分支证明范围，故先改入口结构，原Vite预加载配置不因未成立的非空deps假设改动。静态入口第二次构建再证仅五个死分支外部引用的编译器改名（us／fs／ps／ds／ls→ws／Es／Ds／Ts／Cs）造成原exact-AST不匹配；仅补这一组完全具体的第二AST形状，并证明改名节点全在原`if(t&&t.length>0)`子树，其余AST／Promise与错误路径逐节点相同。仍须原helper所有引用都是局部直接调用、所有deps恰为字面空数组及原固定callback；第三命名、其它结构／逻辑、async／escape／非空deps一律不处理，由原资源门继续拒绝，不做一般名称归一或扩大URL白名单。
- **当前会话与普通导航**：接入完成后仍只原sessionStorage和X-Aboard-Web-Session／CSRF、固定load身份、精确Origin／authority／Fetch Metadata及当前Host／workspace／epoch。浏览器请求使用`mode: cors`但目标仍严格等于捕获的同源URL，以兼容Firefox在`no-referrer`页面下发送精确Origin；不允许跨域目标、不放行`Origin: null`或缺失，也不改变credentials omit／no-store／redirect error。导航／刷新不再取启动cap，只原token boot一次；并发复制页仍first-winner，旧页明确失效，不自动争抢／save／clear。显式手工高级模式与原typed CLI配置兼容，不改原业务协议或Cookie授权。
- **Launcher／资源**：默认自动模式与显式`--manual-pairing`（PS对应开关）分离；OS打开失败仅提示本次启动未完成，不把cap重新展示为默认fallback。复用ShellExecuteW非阻塞dispatch和原stdout／Wait／EOF；隐藏自有Host独立console但不CREATE_NO_WINDOW，保精确身份／隔离console／正常CtrlBreak。原home／managed hashes／--recover／unconfirmed历史／journal完整性不变，不接管任意仍活用户进程。按[退出重开批准](<../../.specify/memory/authorization.md#003-experience-restart-20261106>)，普通PS入口在原run.lock下核registered身份／三个managed配置、无同home活Launcher／客户端、原Host精确PID／出生时间／固定image／命令行归属；明确Y前后核字节，只正常停止原残留，再由原Go恢复归档及ordinary-cold排他／MAC／身份校验，PS不清running。两次真实WM_CLOSE未证明Go通知或原生回调可自动停止Host，因此撤回自动关闭观察器，不把OS有限关闭窗口当排空保证；原失败及unknown保留。普通退出仅沿首次正常signal／Wait／EOF，关闭窗口后的下一次启动走用户明确确认的首次正常停止与原恢复。构建新helper不覆盖正映射的旧exe，验证后PS切精确新pin。
- **独立写集与产物**：当前代理本仓spec／authorization／plan／tasks、体验Go／PS与集成；Workbench仅本bootstrap／page-owner／ContextStore／现有ordinary-web测试及必要构建入口为独立子写集。先冻结语义与接口、完成只读analyze再实施；不改并行M5／生成业务契约。新Workbench产物显式新目录、原source／receipt／inventory／MIME／CSP／限额门和独立Expected重新接收，旧r2与旧验收结果不改签，不把前端源码等同已构建包或自授rights。
- **必须差集与复用**：沿T049–T051／V026，原配对状态机／native信任／业务算法不变部分按原输入复用；新增材料格式／立即清除／Host秘密零泄／普通GET无权／过期和replay／错Origin与Header／StrictMode单请求／未知不退款、导航刷新与旧页拒绝必须测。真实新固定包＋Launcher自动链接完成公开保存／receipt／正式复读／用户clear／退出／新Host重开保数据；系统浏览器dispatch与受控真实浏览器观测分清，不将镜像自动化页面冒真实用户系统页。normal／tag受影响安全父及工具／入口保护按delta执行，旧4096／十五故障／98CLI等未变不机械重跑；最终一批回填和全域文档／相关合成，不逐点收口。

### 配对、刷新与页面能力

- 原 listener 已绑定并开始服务后，才向明确受信本地 sink 交付一次typed ready；默认Launcher按上节自动接入，普通终端仅clean URL，高级手工模式才显示一次配对码。不是普通日志、summary 或 Host 输出。码由 crypto/rand 取128位、120秒、最多5次格式有效错误、常数时间比较、原子一次成功消费。
- 每 Bridge 一个当前 Web 客户端；消费/过期/耗尽或显示半写/失败均不退款、重发、重展示或重跑 Run；重新配对须用户显式重启入口。
- 无 query/fragment 的同源 POST `/bridge/v1/pair` 仅收码，兑换独立256位 Web token，仅响应/sessionStorage/`X-Aboard-Web-Session` Header 使用；Cookie、GET、Host bearer、旧 join 不授权。loopback HTTP 不伪称 Secure cookie。
- POST `/bridge/v1/boot` 先核当前 Connection.Context，正向退休旧 Lifetime/TextPage/确认能力，再原子 first-winner 发布新 token、client/page generations、pageId/关联材料；clue-first 必须创建 session-owned、带同一不可逆 Lifetime 的 TextPage。
- 旧 token/page/CSRF/generation/确认或清理请求不能复活；轮换/响应 unknown 不还原旧凭据、不自动重试。刷新仅当前 token boot 一次；并发刷新/复制标签只首个成功，另一页明确失效，不自动争抢。
- 每 load 只捕获一次 token/代次；操作不重读共享 storage 或自动 rejoin。pagehide 本地截止；BFCache 恢复要求刷新，不恢复发送。服务端只保证当前租约/不可逆退休，XSS 与可信应用脚本属于普通 Web 边界。
- body 前后、boot/动作、Text current 和最终发布全部使用新 Header；保 exact authority/Origin、Fetch Metadata、strict JSON、无宽泛 CORS/Set-Cookie、CSP/禁止嵌入。错端口、Origin:null、外站、Cookie-only、重复/错头和API请求中的URL材料拒绝且零Host dispatch；仅上节已批准的初次页面fragment启动通道例外，材料须在应用接入前同步移除，不能被API或普通GET当授权。
- pair/boot 同样占原请求 owner/限额；最多8未结束请求、16页面，unknown/joining 不返额，无无界队列。旧32 join票/CDP帧/事件额度不移植为 Web 资源。
- 最终交付保原页身份及 Lifetime 发布闩锁，只串行化开始写，不能撤回已缓冲字节。消费者按捕获的 load/request/workspace/openEpoch 丢旧结果；服务端租约校验不代前端迟到隔离。
- 同源pair／boot的HTTP目标始终无query／fragment；唯一启动fragment由页面提前剥离，既不改API目标也不转Host。无编码歧义，原X-Aboard-CSRF只作页面关联纵深保护，不是Cookie授权。全部现行机制由本节拥有；原重复叶已退役，不保留兼容入口。

## 3. Host 原生认证与唯一公共契约

- 原受保护 pipe 核 SID、server/peer、PID/birth/image、FIRST_INSTANCE；`client-bootstrap-v1` 独立 kind、uint32长度+strict JSON 单帧≤8192UTF8，nonce绑定安装/活实例/authority/SPKI pin。未知 kind/version 不 fallback。
- bootstrap 有效30秒、会话 TTL≤300秒；私有回复不入 URL/argv/renderer/日志。Host 原 Store 最多64未结束 binding，含 pending/unknown，满额拒新而非淘汰未知。
- Host 只 loopback TLS1.3，临时内存证书/私钥每启动一代；native 每次新连接先核证书用途/时间/pin及原进程存活，再发 bearer。无 CA/TOFU/明文回退、代理、重定向、TLS恢复、0RTT、HTTP2或连接复用。
- 正式请求 nonreplay body、GetBody=nil、Close=true、直接 req.Write；不为了测试透明重试引入 Transport 或自动 retry hint。每客户端独立登记，页面关闭不等会话结束。
- 003 bearer=`ac1.`+canonical43 base64url(raw32)。token_hash=lowerhex(SHA256("ABOARD-CLIENT-SESSION-V1\n"+canonicalInstallationUUID+"\n"+hostInstanceDigest+"\n"+raw43))；canonical ASCII 禁换行，贯穿 Issue/ConfirmDelivery/Revoke/RevokeSession/Authorization.hash。
- legacy43及其原SHA256(encoded)独立；不 strip/fallback/dual-hash。Authorization 保原 live-binding 引用并在 checkLocked 同验实际 TLS1.3/exact authority/活实例/当前 DB session generation/授权；重启或 listener 替换使旧 binding 失效，不持久恢复或迁 schema。
- 零 grant 主体经私有 `client.identity` 可读真实身份/空集合，不造 grant；legacy Issue/Grant.Action 不可申请该 purpose。每业务动作仍当前 DB 授权；全局 context 的 installation.operator 不冒 workspace read/write/close。
- 新 Issue、ACK激活、metadata 在短 Store.mu 下核 stopping/维护 cutoff，沿 pendingDeliveries/失败撤销/unknown；不把 cutoff 全局塞 readyLocked 去取消已有 session/accepted 工作，不另开 SQLite 或维护锁。
- 唯一业务结构由[OpenAPI](<../../contracts/openapi.json>)及原生成链定义；client/context、visible-workspaces、open-preconditions、client-workspace-opens、client-session-end 均复用原 Host owner。control/Host API/bridge/journal 协商均明确 version1，不按 info.version 猜兼容。
- visible 默认20/max100；cursor≤1024UTF8，HMAC绑定 installation/principal/实际session hash/generation/grantVersion/lastWorkspaceId/limit；伪造/串主体403、陈旧409 STALE_HANDLE，无目标/路径泄漏。
- 用途前置30秒、snapshot≤1024，完整身份/实例/用途/用户 CAS；过期/拒绝不替换用户基线、不造新 epoch。revision canonical十进制字符串、UTC RFC3339Nano，拒额外字段/重键/非法Unicode。
- 首版仅 m1-text/format2/schema1，M2/未知/未接线显示 unavailable、不假空成功或降级；Host 其它 profile 独立。client-context capabilities≤16，实际支持投影沿原 strict enum，不复制旧 T006 样例当当前业务事实。

## 4. 显式打开与同 owner/epoch 重关联

- v1 保原闭态 canonical payload/MAC/closed-only physical Open；旧“首次 open 后仍 open 时重放旧 snapshot→409”保持，不扩为永久 single-use/closed→open→closed 防ABA保证。
- v2 独立 MAC/version 域，仅 observed-open 且绑定非空 epoch；完整 installation/tenant/principal/session/Host instance、grant/registration/expected、purpose、session-hash、canonical 编码/原绝对 expiry 均保。错/混模式、版本、epoch及>1024拒绝，不 fallback physical Open/close-reopen/换 epoch/洗Q。
- 前置先短 Store.mu 核 current/grant/CAS/retained map，离锁读局部；无 owner 保 v1，零创建/Acquire/SQLite/epoch；closed owner 只无IO分类，不调用会创建 owner 的 owner()。
- 已 open 的原 retained singleton 仅经 ordinary `control=false, opening=false` queue/ticket及安装共享容量观察，不借 Status(control=true)调查保留额；末尾重核同 map 指针，Go地址不入 token。若未来 map可替换须另设计 incarnation，不默认兼容。
- v2 执行重核身份/授权/CAS/expiry，在原 ordinary ticket/o.mu 下保 CheckInvestigationReservation、scope/lifecycle/NeedsInvestigation/resources，Validate→同资源 Snapshot→Validate，授权/ctx前后核；要求实时M1 ready，返回当前revision，不覆盖 o.view 历史快照。
- fenced/pending/quarantined/unknown 仍原调查边界；本地 committed Q 未清理不是 Host 持久 unknown，不以任何Q非空拒重关联。零新 factory/lease/SQLite/MarkOpen/epoch/save/clear；不改 key/Attempt。
- 原方法签名仍同 prepare 链立即 Publish/Release 包装；HTTP 持非owning发布句柄到 h.write 完成 Marshal后的 final closure。v1 physical open若已成功但随后Close赢，拒交付但不回滚/二次Open。
- final closure 取得 o.mu后短完整 authorize(Store释放)，核同pointer/epoch/resources/ctx，最后短 q.mu 核 active==ticket、!closing/closed/stopping/drainWaiting、q.epoch；本地发布瞬间再纯内存核 ctx.Err()==nil、UTC now严格早于 until，不只锁前核、不续期。
- 锁序 o.mu→短 Store授权释放→IO→短 q.mu；q.mu内无authorize/IO/finish。q.mu/o.mu释放后才 exactly-once finish；所有拒绝/取消/Marshal失败同一 Release，不复用句柄或跨请求缓存。
- cutoff先赢拒绝；完整 immutable DTO本地发布先赢则可完成响应，此刻释放 ordinary ticket，HTTP claim/ServeHTTP仍负责实际Write/Flush及安装容量。不承诺socket收到时仍open/最新或资源保留至Write结束。

<a id="workbench-consumer"></a>
## 5. 有限桥、结果与第二消费者

- 动作穷尽16项：context、visibleWorkspaces、openPrecondition、openWorkspace、workspaceStatus、listRecords、getRecord、previewText、confirmText、getOperation、reconcileOperation、closeWorkspace、listClues、investigateClue、ackDelivery、exitClient；无任意 Host 方法/路径代理。
- workspace scope精确 installationId/principalId/sessionGeneration/workspaceId/openEpoch；tenant/Host instance另核当前context，不加 strict scope字段。无scope的context/selection省略字段，不用{}或null，不补全局当前工作区。
- title≤256 Unicode scalar，body≤65536UTF8、禁NUL/不归一化；输入/业务输出沿原生成DTO。raw JSON大整数须无损或安全拒绝，不先JSON.parse损精度；expectedRegistrationVersion是canonical十进制字符串。
- preview先验证原生成结果及持久Issue，才给 confirmationHandle；confirm只收opaque handle≤256，原candidate/base/key/最小commit来自journal，不收页面补写。reconcile必须用户显式动作，missing不产生retry/save。
- listClues仅当前原身份metadata：默认20/max100/cursor≤1024，绑定journal-generation/current-principal/client-generation/last-sequence/limit；伪造403、陈旧409，不因分页退休Q。investigate默认explicitReconcile=false，不恢复发送权。
- response穷尽union回显version/requestId/action/scope?、kind=host|local；bridgeError仅invalidInput/invalidContext/unavailable/limitReached/transportUnconfirmed/journalFenced，不能造Host逻辑/持久/物理字段。
- host分支complete才有hostStatus200..599/原DTO；preview可附client.confirmationHandle。unconfirmed无可信Host字段；notSent只用于实际零发送。complete不等保存成功，200/201/202均核Operation/receipt/原key-candidate-target关联。
- committed+匹配receipt确认，202 committed+viewDeliveryFailed仍确认但交付失败另轴；accepted/unknown/截断/错配不成功。校验不藏 `DeliveryID != ""` 条件，deliveryId/UIproof不再业务或清理前置。
- local仅listClues/显式清理/exitClient及本地拒绝，无transport/Host DTO；清理成功retired:true只指已知精确DELETE，exit为localCutoff:true/sessionEnd confirmed|unconfirmed。错误无成功local，不以local替Host结果。
- 外层HTTP200只是union交付，原Host≥400仍可complete+ErrorView；桥非200可能仅{bridgeError}，501 local/unavailable不是Host错误或空成功，消费者须分别解码。
- action body≤1048576B、Host response≤67108864B且生成字段再限、header≤16384B、JSON深度32，在分配/增长前拒过量。pair/boot保当前owner的有限小JSON界，不能仅从旧join4096B推定已验值。
- 静态fallback只GET/HEAD可信资源/页面，不吞 /bridge/、Host API或认证错误；固定manifest/Expected/Source/License及原句柄身份/字节。CSP不加unsafe-eval/通配Origin维持旧包。
- record GET无原子epoch前置；native前后status只拦迟到交付，不是事务快照。提交UI前再核捕获binding/scope；租约/当前授权也不免前端丢旧结果。

## 6. 最小 journal、容量与显式清理

- 原单写Store/N/U/Q、唯一原candidate/version→原key保留，不存正文、receipt、业务终态或Host秘密；每真实新预览由native唯一源Issue，删除后无按浏览器旧candidate补票接口。
- 同原事务U→Q持久确认后，仅本代内存Attempt供原确认路径一次使用；Q只调查。事务unknown零发送/不返票，即使后来见U也不补权；新owner issued/deliveries空、旧Attempt不恢复。
- 持久binding包含installation/tenant/principal/workspace/openEpoch/hostInstance/sessionGeneration/previewRequest/candidate/previewVersion/baseRevision/baseDigest?/operation/candidateDigest及原commit最小字段、generation/N/MAC；previewVersion来自原Host，不接受页面自报。
- metadata=`uint32BE(payloadBytes)||payload||HMAC-SHA256(K,ASCII("ABOARD-JOURNAL-TICKET-V1\n")||uint32BE(payloadBytes)||payload)`；canonical无空白UTF8 JSON，ASCII-key递归排序、无重键/未知/null/非canonical escape，整数用canonical十进制字符串，可选缺省省key；payload含原binding及journalFormat:"1"/journalGeneration/sequence。
- K为本代32byte native秘密；换K须新generation且不得抹旧Q。handle=无pad canonical base64url(`uuid16BE(generation)||uint64BE(sequence)||MAC32`)，精确75ASCII，精确查行后constant-time核完整编码/MAC；MAC不是Host授权。
- source关联=`SHA256(ASCII("ABOARD-JOURNAL-SOURCE-V1\n")||canonical(installationId,principalId,sessionGeneration,previewRequestId,candidateId,previewVersion,candidateDigest))`；不拼文本或正文。N≤9223372036854775807不回绕；MAC/source/foreign行照全量校验。
- |U|+|Q|≤4096，每完整metadata≤4096；逻辑payload≤16MiB不等物理quota。journal-format1、DELETE/EXTRA3、1连接/win32、foreign_keys1/busy_timeout1000/trusted_schema0/mmap0、page4096、每open核M8192。
- Issue同事务用P−F、预留64≤H6144；SQL后pre-COMMIT实际used≤H，否则已知ROLLBACK拒新，unknown fence零发送/不返额。M−H2048只是main数值headroom，不保证rollback/temp/cluster空间或ENOSPC；不autoVACUUM/换库/新代解锁。
- 满额仍可调查/明确清理/退出，unknown仍计额；只有实际已知精确删除才减少真实U/Q占用。长期>4096回收专项延期不取消现有满额/持久失败零正式转发。
- Issue优化只复用同Store同次持锁中局部完整Facts，中间无写/解锁/回调；无跨事务可信缓存。transaction仍保BeginTx、完整next扫描、old/next/pending、WithoutCancel回滚全库核对/页预算/unknown，cold不减逐行MAC/source。
- 用户明确选择清理时，原ackDelivery仅收 `{confirmationHandle,clear:true}`，拒旧deliveryId自动ACK输入；不加别名/自动回收链/UI已提交位或随机proof。原native从同Store解析精确Q/原key。
- 当前TextPage/Lifetime/scope与Host当前授权下查询原key，完整确定Operation/receipt及原行关联；原key查询前后各读取当前workspace状态，拒绝过程中的openEpoch变化，最后在原Store锁及当前页检查下事务删除该精确Q/MAC。这是清理前当前范围复核，不承诺Host与客户端SQLite跨进程原子事务。首片仅已保存且receipt匹配Q，未确定线索不能清理；旧页/错主体/区/原行拒绝。
- 未明确清理、receipt到native但页面未显示、boot/关页/退出均保Q；清理失败不倒退已确认保存、不再save。无Q不证明成功或新发送权。
- DELETE未提交、known提交但回复丢失、事务/物理尾unknown分轴。unknown先原DB/callback/handle真正join；再同生命周期核journal身份/generation/schema/完整性与可定位原事务的完整old/new，只有已证提交减少实际计数。
- pending时SELECT、cancel/timeout或新进程锁空闲不当证明；不可重试DELETE、重建/换代、tombstone或改名未计额表求绿。无法定位/证明仍fenced，首次Close结果不改签。

## 7. 同库正常重开与现有兼容

- 普通CLI不依赖旧cold签发/publisher。`OpenNormalColdStore`/`OpenNormalColdJournal`保持原签名/sole factory，真实exclusive lease/pins、路径对象/schema/完整MAC-source/原行关联全部通过才发布Store；不裸传PreviousEndKnown=true、不另开reader/scratch副本。
- 当前scope由native当前Connection.Context独立取得；同次完整Facts/MAC扫描统计U和Q的installation/tenant/principal。非空而无当前匹配行拒绝，不能过滤空冒恢复；Q0但U非0不为空库。
- 混scope只列举/调查/清理当前匹配行，foreign原样保留、不泄漏/重绑；U/Q全空只表示无可恢复线索，不造旧全局owner/Q3证据。Bind先于任何页面能力/调查，不以currentScope自证原行。
- 合法空slot/anchor可原existing factory；历史签名帧若存在仍验完整性/physical/generation/Facts/scope，坏帧不能忽略。admitCold/openStoreWithCold/rotateColdEpoch去“必须history”，保结构校验和原代次轮换；旧签名消费后不再强制普通退出Publish。
- 两处真实factory边界都不能漏：openStore，以及Store.Investigate在原DB首Close真实join后、仍持同lease/pins的候选fixed.Open；原轮换须在各factory前且Flush known。不是“只有openStore一个开库位置”。
- slot沿原host.lock固定4096字节和同一handle同步IO；未知/截断/非固定界/未知版本fail closed。lease释放前须所有producer返回且不可逆封闭后续IO；Stop known只证无晚写，不把write/flush error改成功，retained partial PhysicalCloseUnknown永久聚合。
- 首次Create仍原路，仅原精确known-cleanup创建碰撞选择已有库；存在本身不授准入，未知创建/cleanup不得正常重开。新排他不洗旧业务/Run/Connection unknown，原已取得Attempt请求可能后来完成。
- 不改原schema/预算/manifest/历史兼容，损坏/未知格式不删库重建或假无历史；将来格式演进另给预览、排他与恢复策略，不借客户端回退重放。
- 既有有限活后继仅是可选兼容分支，不是普通cold前件；其原有限一次来源、IPC/nonce/Claim及真实尾约束不因普通入口简化取消，不扩大到任意crash/无限后继/通用恢复。

## 8. 生命周期、worker、锁序与 Release

- 关页/刷新只退休页面租约，不End Host、不取消accepted；exitClient先截止本Web客户端全部页/材料/迟到发布，再原Connection.End一次cache只撤自己。DB撤销完整确认才confirmed，否则本地已截止/待确认；独立CLI/其他session继续。
- 入口等显式Web退出或native ctx，不等浏览器进程；HTTP/request/static read handle/TextSession实际尾known才正常结束，Web graceful另要求session End confirmed且无启动前置失败，不伪browser joined。
- Store/Connection仍按原借用关系，Bridge不擅关borrowed Store/Connection。factory前先归属partial/根，原首次Close/err/done粘滞；unknown保完整依赖图，不kill/reClose/reEnd/rebuild，不用新图known清旧图。
- native文档锁仅保护本地状态、不可逆lifetime与非阻塞通知；registration worker不持该文档锁等RPC/Host/TextSession。Bridge登记、预留、发布与cutoff锁只短持，不跨worker join或外部IO。合法业务动作仍可按原同步契约持TextSession锁，真正返回并释放后才唤醒worker；不把局部短锁规则扩大为所有业务锁禁令。Handler保持h.mu→Lifetime发布门；journal保持TextSession.mu→Store.lock→仅本地Lifetime见证，不能反向回调native/Handler锁。
- retired-only内存清理必须同TextSession、精确TextPage指针、不可逆Retired()见证；完整预检同页关联后才原子清旧热关联，任何pending/fenced/DELETEunknown/first-end未知不部分清理；其他页不动、数据库/Q/N/MAC/key/Attempt不动。
- Current=false、TryLock busy、nil/foreign见证或snapshot拒绝不是退休；新Web不再mint独立UIproof。旧实现仍实际持有的proof/worker根，只有其原正向退休与真实结束才可回收，不从新模型反推已结束。
- 若既有registration worker仍在所结束的资源图：启动前根化ctx/容量1合并通知/done/首次状态；短锁与cutoff线性化，known-not-started不等虚构join，running仅原唯一goroutine关done；通知不关闭channel、不另建pump/owner。
- 原worker不持文档锁跨RPC/Host/TextSession；已知action真正返回且释放TextSession锁后才一次completion唤醒，busy不轮询/remint，unknown保根。cutoff→取消只读等待→真join唯一worker→原依赖逆序首次结束，join时不持发布所需锁。
- 上述保留仍被借用的物理责任，不复活CDP“每document登记一次”作为普通Web要求。16槽/8在途及未知计额、最多一个待退休旧关联保持有界，不把清空map当恢复。
- 不完整TLS仅窄校准：!readComplete且调用TLS.Close前原socket首Close已知，仍核取消AfterFunc真实停止/join、Body首Close成功、唯一TLS.Close真正返回且同socket/首cache关联；保存close_notify错误但不自动当物理unknown。
- 完整响应沿原TLS判定；真实socket/Body/回调未知继续fence/retain，未确认请求无status/body。新局部排空不倒签旧截断unknown、不证明Host SQL/session撤销/React/CLI完整结束。

## 9. 可选有限后继的当前兼容约束

- 仅显式一个独立同产品exe后继、禁止递归第三个；不传旧bearer/K/owner/Attempt/proof。新进程自行protected bootstrap/当前Context，安装/tenant/principal/Host instance相同、session独立、授权重新核。
- 原完整openComplete Store在lease/DB pin有效无pending/fence时，冻结canonical root、目录/lock/DB三个native.Identity及generation；同次原DB/目录/pin/lease首次尾全部known才opaque共享一次receipt ready，不从partial/历史Close追造。
- Run借用真结束、Connection本地物理首尾known才发证；logical End不confirmed不额外否定physical known。旧任一真unknown无OFFER/无子，不用生命周期JSON/config/argv当许可。
- 新图先根化root/DB真实read/list pins，share-read/write但不share-delete，无第二writer lease/SQLite IO；旧Store仍原首次Close。后继当前exclusive lease/DB pin同partial核三对象；实际root/DB连续靠见证，当前排他靠后继lease。
- 原lock read/write share=0，真实read pin冲突、duplicate阻后继Acquire、metadata-only不证sharing；lock ID相等不证全程anti-ABA。不声称抵抗同权限恶意native，未来native adopt不能暗改Acquire/加第三文件。
- 随机单instance overlapped pipe、当前SID/SYSTEM protected DACL/FIRST_PIPE_INSTANCE/REJECT_REMOTE_CLIENTS；子亲开client端，父核真实child PID/birth/image/token，子以降权QUERY_LIMITED_INFORMATION|SYNCHRONIZE父handle交核server身份。
- OFFER→CLAIM→GRANT→ACQUIRED exact-key/version/角色/32byte nonce，四帧各≤4096B；root用原receipt摘要/真实tuple，不传任意路径命令。单一≤30s原生期限且较早caller优先，不滑窗/换ctx续办。
- issuer写GRANT前ready→spent，先原见证首Close全known再有效GRANT；重复/并发/断线/短写/取消/丢回复不退票重发/换nonce生子。见证首unknown无GRANT/factory0、保新图，不污染已证旧known。
- receiver在同一次Acquire/actual pins的pre-DB callback CLAIM，GRANT绑expected generation/actual partial/新身份，回包重核同pins后才fixed.Open；不先burn再裸Open PreviousEndKnown。fixed.Open本身已有连接级PRAGMA，之后先核meta actualgeneration再configure/schema/MAC/Facts/integrity，不能声称DB IO前已核actualgeneration。
- 新Store发布才ACQUIRED；ACQUIRED丢失不撤销已独立Store，父退出不租约式取消子。Run前子先完成IPC/event/pipe/父查询handle首次尾，unknown保新图不Run；CancelIoEx非join，completion前不Unpin/清buffer。
- receipt-copy真实并发须同partial恰一generation/一Denied/factory1；Source-copy同server竞争须一完整四帧/一精确单槽拒绝且双join。真丢GRANT必须spent/见证known、真实GRANT提交失败0字节、receiver未验证/ACQUIRED、same-partial callback失败/factory0，不用CLAIM后随便Close/合成error代证。
- 见证首Close负例须实际同DB pin/真实CloseHandle失败/非零errno、有效仍protected handle，spend且无GRANT/generation、ErrStoreUnknown、preDB0并保partial；不deprotect/reClose/rebuild/等进程退出冒正常清理，不把合成Close error代这个负例。
- 子独立CreateNew stdout/stderr、私有目录/DACL，禁止journal/所有profile内，不NUL求绿；stdin只读NUL。仅显式继承降权父锚+三stdio，不继承旧DB/lease/Host pipe/browser；父不Wait/Kill子，selected句柄释放不冒ProcessJoined。
- 子在os.Exit前stdio首Close，失败非零/独立轴、不改Store/Con已知；父只在子实际exit0/同handle结束后读最终文件EOF。selection只pid/birth十进制串/imageDigest，不是许可。可选Q见证同Store锁全Facts/MAC/source最多2条完整，否则样本；摘要非raw整行、缺字段非空，恢复POST增量0另由原Host事实核。
- 新图失败spend不回、unknown保图；普通cold不强制这条链，旧模式不可被可选分支假装已升级。单进程原生/TEST/人工双CLI/正常cold/完整联合分别核证，不重签旧负例。

<a id="workbench-reception"></a>
<a id="build-freeze-reception"></a>
## 10. 静态消费者交付、诊断与验证差集

- 新Web consumer由Workbench原owner交独立版本；Host不patch全局fetch/旧bundle/Expected。缺适配时真实React明确unverified；合成static consumer仅核Host切片，不代用户/来源权利/发行。
- 固定包保独立Expected/Source/License、raw/旁车/完整资源/notices/锁/构建输入/原失败。原[接收design叶](<design/protocol-consumption.md#workbench-consumer>)及既有receive_workbench工具是原owner，不新造规范/runner。
- result原exit／phase、completion固定组合／四pins、全成员双采及64MiB／128MiB／2048成员界的唯一细则见[接收消费规则](<design/protocol-consumption.md#workbench-reception>)；技术接收不签权利／业务／联合，不执行包内代码、不选latest或自举Expected。
- bridge server显式stdlog.New(io.Discard,"",0)，保原handler/期限/容量/SetKeepAlivesEnabled(false)，不落全局stderr。sink canary不冒真实panic/Accept/秘密泄漏发生。
- 可选ABOARD_CLIENT_BOUNDARY_SUMMARY=summary-v1只非阻塞复制白名单enum/bool/int，无新worker/队列/IO/业务权，不持诊断锁跨业务/回调。Run pre-Close投影json:"-"，CLI原必要尾后stderr单次一行含LF≤2048B；默认四键stdout不变，写失败不retry/关writer/改物理或业务结果。
- 无摘要/坏摘要/Run或Close未返/blocked write/外层到期均观察unknown，不强关拿结果；Current拒绝类/handler状态/上游状态分轴，解析或snapshot不授退休。真实secret扫描包括完整原stdout/stderr、未知JSON键值/原始与转义/URL/base64及静态/DOM/storage，不只重marshal Event投影。
- 历史人工观察窗默认90s/外120s，明确summary120s/外150s只在root出生选；有限Q09原10min/外12min、子尾12s、产品RPC/IO默认30s/open30s均不延长/滑窗。取消/超时不当资源归还，人工可见与机器Wait/EOF/IO分轴。
- 每轮记录实际delta→受影响V/独有分支→原证据及源码/输入/环境复用依据→必须差集；不全仓哈希、不拿HEAD代dirty、不静态/Mock绿灯代真实联合，不把所有旧日期“待验”当当前派单。
- 必须保SC001双方A/B各3条创建更新/每步正文版本receipt/预览非变/正常Host重开新认证epoch；SC006十健康共同发起同基线对恰一receipt一STALE_BASELINE，不另强制胜方或冒锁临界同时占用。
- 必须保SC002真实owner/A-only/无权、SC003安装/主体/session/workspace/epoch五轴与当前授权/旧scope拒绝；SC004可信200/202 committed-viewfail/accepted/unknown/错配/截断分轴。
- SC005故障RST/截断/timeout各≥3、SC007双击/remount各≥3，逐消费适配/bridge/native实际Host层核默认自动重发0/新key0及Host同key唯一正式效果；取消的是生命周期物理POST≤1，不是次数或默认策略。未来引入真实Transport/replay前件须恢复透明retry对应≥3义务，不为覆盖造前件。
- 若沿旧真实Host故障方法复用：native body后真实EOF才complete；RST仅原handler Write/Flush正常返回、wrapper未返时先own槽→Hijack/type-check/SetLinger0/首次TCP.Close cache，不TLS.Close/fallback/reclose；完整body可能已到，不假称零receipt字节，Write前Hijack导致Go1.27.2 finalizer nil panic不可用。
- caller1s只TEST较早child，原parent live时先采真实DeadlineExceeded再manual cancel；Host arrival早于冻结child期限，Done观测不早于期限、server只称Canceled；双方原finish/等待槽在同3s绝对界各join恰1，nil/trunc/RST不新增等待，不签生产30s语义或旧unknown已结束。
- SC008真实accepted物理pending下取消等待/关页/退出保A锁/B进展至原drain/join；Q2多页退出confirmed/unconfirmed、Q3普通浏览器/桥独立cold、当前身份/竞争锁/替换/坏MAC/无匹配及混scope/无权、满额/落盘失败0发送均按现行入口补证，不用warm/finite正控代cold。
- SC009–011保pair时限/尝试/并发/重放/输出丢失、所有Header认证sink、旧租约/boot竞争/复制标签/BFCache/clue-first/交付退休互斥、权限及秘密零公开；旧Cookie/CDP阴性仅原模型事实，不自动覆盖新Web。
- SC012固定真实React+normal Host+独立normal CLI组合，合法/非法深链/API隔离、不支持能力、双向Tab/背景隔离/Portal/初焦点/Escape/回焦、三搜索及About/主题；真实键盘/人类操作/用户接受与自动化分轴，来源许可/内部使用权/发行未闭不得N/A。
- 原T025/026/028/038及受影响V007/008/010/020/021、普通入口与normal/tag按实际差异取证；T029旧有效技术组合只签原subject，不取消其成果也不拼成新Web已验。文档归档不重开无关长actual，也不能减少上述安全/次数/恢复/最终组合义务。
