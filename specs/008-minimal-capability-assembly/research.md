# 008 有界复用与设计取舍

日期：2026-11-07。R1–R5保留初始设计阶段的有界只读取证及当时未验结论，不作为当前实现矩阵；该阶段没有运行产品、安装／下载依赖或业务。后续[Workflow接入授权](<../../.specify/memory/authorization.md#008-workflow-integration-20261107>)下的新工件、真实差集结果及局限见R6，当前进度仍只归[tasks](<tasks.md>)。源码核对、合成运行、发行者／许可审核和用户／Workbench验收分别陈述；不以后来通过改写旧失败。

## R1 — 复用唯一Cordis，不把Agent实现冒称跨域平台

### 事实

实现查询首先使用codegraph，精确查看[原registry](<../../runtimes/agent-js/registry.mjs>)：

- 第12–39、71–75行使用AgentRuntimeSelection／AgentRuntimeCapabilities；第150–152行发布必须有multiTurn、hostModelGateway、workspaceBusinessTools三项。这是Agent消费者条件，不是Workflow／Knowledge共同协议。
- 第44–60行只有一个原Context与reusable adapterPlugin；第76–98行从原registry children取实例，以`extend(...).isolate(serviceName, Symbol(serviceName)).plugin(...)`隔离原service，启动返回后另核active／status／identity。
- 第107–131行读取核原opaque handle、完整binding、原service identity、active及原children membership；WeakMap只关联原句柄，不是第二tuple→adapter注册表。current按sameScope寻找，不是全Kernel只有一个current；当前sameScope包含runtimeId／runtimeVersion／contractVersion。
- 第147–168行原handle CAS与截止／发布，第189–209行截止保handle、已发布实体不允许按未发布stage路径清除；dispose不证明实际IO／进程结束或资源返还。

本地固定`@cordisjs/core 3.18.1`的声明文件中可核Registry.get、MainScope.children、get／set／provide、reusable／inject、extend／isolate、effect／Disposable、ScopeStatus.ACTIVE=2、start／stop和dispose。这些仅是静态API证据，不能从void／boolean／Promise返回形式推导异步后代实际退出。对core源码的codegraph精确查询未有索引命中，定向src发现也无文件；随后只读已安装声明，不是假称已审计上游实现。

公开资料使用[上游Cordis仓](<https://github.com/cordiverse/cordis>)及其直接推荐的[入门资料](<https://deepseek-harness.github.io/deepseek-harness/reference/cordis-primer>)：原服务key、inject与effect／disposer可复用。该入门是DSH vendor说明，不是本机3.18.1的兼容／退出运行验收。

### 选择及拒绝项

沿原root／reusable plugin／children／隔离service扩展明确能力替换范围、描述及Host control；不复制三套Context或三张注册映射。Host准入投影只引用原handle和真实scope，不独立判定“已注册／ready”。

必须区分替换范围与精确调用绑定：若换provider／版本仍把这些字段放进替换范围，会留下两个各自current，旧代未截止。设计按同安装／租户／工作区／openEpoch／能力slot替换，所有包／provider／契约／generation仍进入原调用的精确身份。当前Agent专用gate保留给Agent端口，不用于拒绝合法非Agent消费者。多能力包按slot发布，不承诺整包／组合原子换代。

原Cordis的inject只解决服务依赖可见／启动，不验证官方来源、锁文件、完整包闭包、当前权限、持久提交或业务准入；effect／stop／dispose不是原实体wait／EOF／close证据或OS沙箱。拒绝再造DI／事件平台、通用业务broker或用disposer返额。

未来验证：三域并存、只截止目标slot；provider／版本变化确实替换原slot；错原handle／契约／generation、stage失败、发布ack unknown、旧代迟到与实际尾。全部未运行。

## R2 — 包闭包与能力依赖是两层，当前不增加解算库

### 精确依赖事实

[Agent package清单](<../../runtimes/agent-js/package.json>)第1–17行为private ESM `@aboard-host/agent-js 0.0.0`、Node`>=22.19.0`，直接依赖`@cordisjs/core 3.18.1`、三个Pi包各`1.5.0`，override cosmokit`1.6.2`。这些不是可分发三域官方能力包的证据。

[原lock](<../../runtimes/agent-js/package-lock.json>)是lockfileVersion3；第419–426行固定Cordis精确版本、resolved／integrity／license，cosmokit在第716–720行锁为1.6.2。传递包的范围声明及optional peer元数据仍存在于lock条目，因此“根依赖写精确版本”不能代替完整解析树。此次未运行npm、未核实际安装字节或授新依赖。

[npm官方package-lock文档](<https://docs.npmjs.com/cli/v11/configuring-npm/package-lock-json/>)及其[同源raw正文](<https://raw.githubusercontent.com/npm/cli/latest/docs/lib/content/configuring-npm/package-lock-json.md>)说明packages locations、version／resolved／integrity、SRI及optional／scripts／os／cpu。raw是moving latest，本研究仅用其稳定结构解释，不据此声称本机npm版本或执行准备。网页正文导航截断时采用同源raw，不采用搜索命中的第三方文章。

### 精确解析取舍

- 官方包是受信发布artifact身份＋精确版本／摘要／平台／固定入口；能力contract独立；provider是明确所选实现；generation是本次原实际装配实例。不能混成一个version字符串。
- 包内npm传递树使用原锁／发布清单给出的精确locations／版本／SRI；同名不同版本可合法嵌套。Host官方artifact身份冲突与npm包名重复不是同一个规则。
- Host能力required／optional图独立核provider选择、契约及闭包。有限官方目录已给精确输入时，仅需有界遍历、去重、环／缺项／歧义／兼容及摘要冲突检查；不引入SAT／SemVer solver，不重写npm，不运行时解latest或偷偷install。
- required必须满足；optional只在用户明选／对应功能实际要求时进入预览闭包，不以“可选”隐含激活。运行缺硬依赖必须拒绝，不能删边求成功。
- 期望摘要必须来自受信Host发布目录／明确allowlist，而非候选包自己声明。摘要仅证明符合期望字节，不证明代码无恶意；scope名称、HTTPS、publisher自报也不构成官方信任。

首片复用标准摘要／SRI与原单源OpenAPI，不新增注册库、解算器或通用包管理依赖。当前没有真实三域发布artifact时保持unresolved状态，由B／C／D提供各自精确受信发布输入后才可安装／执行；不因此阻塞规格、设计、任务或其独立业务推进。未来若支持范围、任意源、复杂peer解算或在线渠道，须另核成熟工具、版本／许可／完整锁和授权，不属于本片默认范围。

## R3 — 原Host授权、资源与正式存储才是共享边界

本轮codegraph精确核对：

- [当前Authorization](<../../internal/installation/auth.go>)第151、224、245行附近以原安装数据库逐次核主体／grant／scope；不是原型Sessions map，也不是持久化执行票据。
- [原OpenOwner装配](<../../internal/installation/workspace_open.go>)保真实scope／原容量；[操作容量](<../../internal/installation/operation_capacity.go>)与[原引用](<../../internal/workspace/reservation.go>)承载同一计数与物理引用，Retain／Release不授权限，不为每层重扣或早退。
- [Agent安装Run准入](<../../internal/storage/sqlite/agent_installation_runs.go>)有Agent profile、model Provider约束及单安装run_reservation计数。非模型域不能直接伪造Agent Provider DTO；由原owner作有类型的最小扩展，不开第二池。安装Run准入与OperationCapacity也不相互代证。
- [原schema选择](<../../internal/storage/sqlite/schema_profiles.go>)明确genesis不是迁移指令；[安装Store](<../../internal/installation/store.go>)已有open不初始化／修复。006设计提出的新profile号不等于已实现支持；008不预占下一号。
- [原HTTP dispatch](<../../internal/transport/http/dispatch.go>)沿原scope／late-auth交付；[OpenAPI](<../../contracts/openapi.json>)是公开结构唯一来源，未来产品CLI／客户端消费而不写DB或第二schema。

选择：安装、组成、intent、当前generation、领域事实分owner／分确认；无跨库“总体回滚”。保存unknown保原关联、无换key重发；当前调用与结果再校权；inspect／历史无技术准备。包卸载后保元数据和有权历史，但007删除来源正文阻断不能被此承诺绕过。拒绝新权限中心、内容主库、池或SDK历史。

## R4 — 真实跨域输入和局部串行，而非全仓前置

- [005原设计](<../005-m5-minimal-run/plan.md>)已有最小Cordis／实际尾与Agent业务接缝；原第二真实Runtime、多轮工具和原验收仍归005。扩共享scope只复验实际受影响差集，008整体不是B继续的前置。
- [006当前设计](<../006-workflow-first-slice/plan.md>)给出`workflow-execution.v1`窄端口、固定Eino来源、typed run／原池／原候选及schema请求。这些是C designed输入，不是008已交付能力包。C原T001是其实际共享冻结点，“A”是集成角色而非本会话全仓放行权；C可按自身授权补其必要接缝。008只协调真正重叠的Kernel、schema、契约文件。
- [007原规格](<../007-knowledge-first-slice/spec.md>)要求本区资料＋原生PDF／XLSX／SRT／VTT、语义查询与类型化引用，首次／更新／已知丢失重建须明确操作，两种真实检索均属完整门。008不选索引触发，不复制其质量额度，不把准备与内容／索引可用合成ready。D发布输入／端口／技术准备无业务副作用证据是相应联验前置，不是本轮设计阻断。
- Workbench及其他客户端独立授权／接收；本片先交付本仓公开产品路径，不跨仓写实现，不以协议材料代接收。

旧检查`run-b6b7xcqd`全域失败（006 research当时缺plan／tasks及旧fragment）仍保留，C交接按原错误和当前输入差异，不冒签C收到／修复或用之后绿抹旧失败。末次指纹复核的安全网阻断保持，不重试、不绕过、不扩大到全仓哈希。

## R5 — 待实施验证，而非继续调研的借口

选型已足以形成最小设计和有依赖任务；不再建通用供应链、协议库或专项证据框架。初始设计时待核：官方artifact及完整预算／许可，实际schema版本与单writer，三域窄契约和prepare资格，原Cordis替换scope与005兼容，同池及物理尾，正常open零业务副作用，真实三域／第二实现与本仓产品路径。未获对应授权的外部后果和未交付输入仍不能由猜包补齐；后续本地Workflow差集证据不将上述全部门改签通过。

## R6 — Workflow接入的实际差集与新输入
### 新工件与摘要域
### 已运行与不能外推的边界
### 失败、unknown及证据复用
## R7 — 恢复原任务后的实际安全差集与局部缺件
### R7 等待边界及两个真实客户端进程
### R7 独立新Host与实际零业务重开
### R7 受影响协议及检查组件复验
### R7 Agent原设计预算冲突与Knowledge局部依赖
## R8 — 完整inventory技术修正与真实资格化差集
### R8 公开描述与原生完整输入分层
### R8 真实Agent资格化及未闭门
## R9 — 完整登记与受信闭库引用前置（首次编写记录，后续复验见R10）
### R9 实际命令与首个失败
<a id="r10-agent-package-qualification-and-reference-recheck"></a>
## R10 — 当前源码的真实Agent包资格化与引用读取复验
### R10 本地完整Agent包实际结果
### R10 独立引用前置复验及下一实际缺口
<a id="r11-agent-original-native-preparation"></a>
## R11 — Agent原动作持久化与真实原生准备
### R11 有类型原事实与共享保护
### R11 真实Node／Pi准备与关闭
<a id="r12-agent-public-actions"></a>
## R12 — Agent有限公开动作与实际HTTP消费
### R12 接口、原事实与当前输入
### R12 实际检查与失败边界
### R12 原HTTP真实消费、关闭与剩余门
<a id="r13-agent-prepared-business-consumer"></a>
## R13 — 2026-11-08：精确8/7 Agent原业务消费
### R13 原owner、输入与首个真实缺口
### R13 受影响检查、真实失败及最小修复
### R13 新公开业务消费者与保留门
<a id="r14-agent-host-input-and-native-cli"></a>
## R14 — 2026-11-08：受信Host输入与独立原生Agent CLI
### R14 最小接线及组件差集
### R14 真实失败、输入漂移与新资格
### R14 独立进程实际闭环及未闭门
<a id="r15-original-package-lifecycle-persistence"></a>
## R15 原包安装／卸载意图持久化接缝（2026-11-08，源码已落，相关Go验证未运行）
<a id="r16-agent-ordinary-reopen-and-package-persistence"></a>
## R16 原Agent普通重开实际消费与原包持久化差集（2026-11-08）
### 原包持久化：实际失败、最小修正与验证
### 实际独立新Host普通Open
<a id="r17-workflow-owned-install-and-consumer"></a>
## R17 Workflow原operation owned安装与实际业务消费（2026-11-08）
### 原owner与有限native适配
### 最小失败与当前修正
### 实际owned包消费者
<a id="r18-workflow-owned-uninstall-and-history"></a>
## R18 Workflow原互锁、实际卸载与当前权历史（2026-11-08）
### 原owner与完整集合
### 失败与必须复验的差集
### 真实产品操作与保留范围
<a id="r19-workflow-actual-run-tail-and-partial-removal"></a>
## R19 真实在途Run、未知首尾与部分移除（2026-11-08）
### 同一原Run与资源尾
### 故障与最小差集
### 当前实际结果及未闭范围
<a id="r20-workflow-package-public-product-and-cold-history"></a>
## R20 包生命周期公开产品与独立Host包历史（2026-11-08）
### 原产品适配
### 失败、事实和最小修正
### 实际结果与当前边界
<a id="r21-agent-three-turn-original-consumer"></a>
## R21：Agent实际装配的固定Session三轮原工具与独立Apply（2026-11-08）
### 当前输入与实际结果
### 失败分类、复用与剩余门
<a id="r22-agent-eino-original-assembly-consumer"></a>
## R22：复用同一008消费者接入原真实Eino（2026-11-08）
### 本次差集与实际结果
### 复用资格与未闭门
<a id="r23-agent-original-assembly-slot-and-consumers"></a>
## R23：Agent原slot扩展及当前双SDK消费（2026-11-08，T006／T009／T021子范围）
### 问题、最小方案与原责任
### 分层验证与当前固定输入
### 复用、差集和未闭门
<a id="r24-agent-formal-provider-replacement"></a>
## R24 原Agent正式组成provider换代与原业务消费（2026-11-08）
### 最小原接缝与取证范围
### 本批实际结果及原失败
### 输入复用及未闭门
<a id="r25-agent-original-model-inflight-replacement"></a>
## R25 原Agent模型在途换代、晚响应截止与原本地尾（2026-11-08）
### 实际闭环与边界
### 原失败、契约核对与最小复验
### 复用与剩余门
<a id="r26-agent-original-publish-reply-caller-boundary"></a>
## R26 原Agent实际发布ack与调用者30秒边界（2026-11-08）
### 原接缝与可证伪范围
### 实际结果与复用
<a id="r27-agent-late-publish-first-close-unknown"></a>
## R27 原发布晚ack与首次关闭unknown（2026-11-08）
### 同一原资源图与实际结果
### T017局部输入复核，不设全D前置
<a id="r28-workflow-removed-independent-run-body-history"></a>
## R28：物理卸载后独立新Host读取原Workflow Run与正式正文
<a id="r29-workflow-removed-current-history-rights"></a>
## R29：物理卸载后原历史的第二主体与当前撤权
<a id="r30-agent-original-disable-and-explicit-reprepare"></a>
## R30：原Agent有限停用与新的显式准备
<a id="r31-agent-disabled-independent-native-cli-reopen"></a>
## R31：原生CLI停用与独立Host普通重开负控
<a id="r32-agent-unconfigured-package-independent-reopen"></a>
## R32：未配置Agent发行时独立Host普通重开与原历史
<a id="r33-agent-current-state-finite-read"></a>
## R33：Agent当前状态有限读取接线与原生续验
### 原runner恢复后的实际续验
<a id="r34-agent-current-state-reader-rights"></a>
## R34：prepared当前状态的独立读取权与撤权
<a id="r35-agent-current-state-late-read-delivery"></a>
## R35：原状态生成后的交付前撤权
<a id="r36-agent-current-state-original-publication"></a>
## R36：原生换代进行中与首Close未知时的当前状态
<a id="r37-agent-current-state-workspace-isolation"></a>
## R37：当前状态两区隔离与逐目标读取权
<a id="r38-agent-owned-package-consumer-removal-and-cold-history"></a>
## R38：Agent自有安装、原SDK消费、受阻与物理移除及独立新Host当前权历史
### 当前输入、组件及失败边界
### 实际业务、物理移除及独立Host
### 复用、局部依赖及未闭门
<a id="r39-agent-package-public-original-operation"></a>
## R39 Agent包有限公开产品与原accepted操作（2026-11-08—09）
### 本批范围及唯一契约
### 真实30秒缺口与最小原操作修正
### 检查与新资格化输入
### 保留失败与差集修正
### 当前原生公开闭环
### 复用与未闭门
<a id="r40-original-composition-task-exit"></a>
## R40 原T001／T005有限承诺收口（2026-11-09）
### 原出口、复用范围与唯一新增差集
### 当前结果与有限完成结论
<a id="r41-original-kernel-task-exit"></a>
## R41 原T006单一Kernel承诺收口（2026-11-09）
### 原出口、已实现范围与真实差集
### 原实际证据复用与有限完成结论
<a id="r42-original-control-lifetime-preflight"></a>
## R42 原T007接缝核对与runner占用（2026-11-09首次复验前的阶段记录，后续见R43）
<a id="r43-original-control-catalog-preview-admission-exits"></a>
## R43 原T007与后续T002／T003／T004出口（2026-11-09）
### 1. 接续原依赖，不重开实现
### 2. T002形成有限资格输入，不冒签正式发布
### 3. T003唯一新增断言与T004实际准入复用
### 4. 本批原出口与仍未到的门
<a id="r44-original-layered-state-and-original-operation-reopen-exits"></a>
## R44 原T008分层状态、T011原关联与T012重开出口（2026-11-09）
### 1. 本次唯一代码差集与实际结果
### 2. 旧资格拒绝、当前完整输入与复用边界
### 3. 原出口、有效证据与未闭门
<a id="r45-original-pure-preflight-oracle-and-zero-effects"></a>
## R45：原T018／V01独立预检oracle与真实零效果出口（2026-11-09）
### 1. 原承诺、首个真实缺口与最小修复
### 2. 独立纯oracle与原边界
### 3. 真实公共预检／关闭态inspect与零效果
### 4. 原失败、复用与结算
<a id="r46-original-unobserved-confirmation-and-local-knowledge-inputs"></a>
## 2026-11-09 R46：原T020丢确认差集已编写，实际共享编译阻断与T017定向输入
### 1. 原承诺、改动与尚未执行的出口
### 2. T017只读输入刷新：有新资产，不是新资格
### 3. 可复用原端口及T017剩余条件
### 4. 复用、未闭门与本批结算
<a id="r47-original-composition-unobserved-confirmation-exit"></a>
## R47 原T020丢确认、新进程调查与V03结算（2026-11-09）
### 实际阻断变化与本次差集
### 丢确认与独立调查实际闭环
### 原V03逐项覆盖与复用差集
### 本批结算与剩余门
<a id="r48-original-slot-replacement-implementation-exit"></a>
## R48 原T009有限换代实现出口（2026-11-09）
### 原承诺与本批差集
### 当前原实现与新检查
### 原义务与有效实际证据复用
### 结算与后续原任务
<a id="r49-original-disable-removal-and-history-implementation-exit"></a>
## R49 原T010停用／安全移除与历史实现出口（2026-11-09）
### T010原承诺与本批差集
### 当前原屏障检查
### T010逐项义务与有效实际证据复用
### T010结算与后续原任务
<a id="r50-original-two-workspace-shared-package-qualification"></a>
## R50 原T019准入／双区共享包卸载真实验证出口（2026-11-09）
### T019原完整义务与定向差集
### T019真实公共闭环与原事实观察
### T019失败保留、证据复用与结算边界
<a id="r51-original-three-slot-replacement-and-confirmed-owner-failure"></a>
## R51 — 原T021三slot联合换代与确认后原owner首次Close失败（2026-11-09）
### T021原完整验证出口与仅有两项新差集
### T021当前原Kernel与原native失败证据
### T021原V04义务逐项结算及输入复用范围
### T021失败保留与本批结算边界
<a id="r52-original-finite-public-client-and-independent-handoff"></a>
## R52 — 原有限公开族、原生选择保存与独立样例交接（2026-11-09）
### T013与T014原承诺及实际服务边界
### T014唯一契约样例及当前组件检查
### T014原生选择与明确确认的唯一新产品差集
### T017当前局部缺件与本批未闭门
<a id="r53-usearch-original-handoff-public-consumption"></a>
## R53 — 主USearch交付的原公共装配与独立只读状态消费（2026-11-10）
### T017本批原承诺与新增可执行交付
### T017主实现的唯一新增实际操作闭环
### T017子范围结算与后续原门
<a id="r54-knowledge-ordinary-open-exact-input-boundary"></a>
## R54 — Knowledge普通Open薄适配与原交付精确配置边界（2026-11-10）
### T022本批原接线与已过保护
### T022实际拒绝、配置差集与未运行范围
### T022子范围结算及原输入交接需求
## R55 D冻结闭集核对与独立Host冷启动unknown（2026-11-17）
<a id="r55-frozen-usearch-handoff-and-host-cold-ready-unknown"></a>
### 输入变化与本次唯一重开范围
### 当前产品与最小独立运行的实际结果
### 有限结算与下一动作

原 research.md R6–R55：Workflow 接入后的逐轮实施差集、真实运行结果、失败与未闭门记录（2026-11-08 至 11-17）。当前进度见 tasks.md；各 R 小节标题与锚点保留于此，原始证据、失败与 unknown 全文归档，不删除、不改写。

[迁移正文](<archive.md#research-r6-r55-implementation-evidence>)。

