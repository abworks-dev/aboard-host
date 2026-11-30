# 008-minimal-capability-assembly 历史档案

> 只读：历史原文；不是当前需求、设计、派单、权限或进度 owner。归档日期：2026-11-26。当前入口：[spec](<spec.md>)、[plan](<plan.md>)、[tasks](<tasks.md>)、[research](<research.md>)；权限唯一见[项目授权记录](<../../.specify/memory/authorization.md>)。原失败、unknown 和未验结果不因迁移改变，当前有效义务仍由原 owner 承接。

## 迁移索引

- [research-r6-r55-implementation-evidence](<#research-r6-r55-implementation-evidence>)

<a id="research-r6-r55-implementation-evidence"></a>
## 归档单元：research-r6-r55-implementation-evidence

[原位置](<research.md#r6--workflow接入的实际差集与新输入>) · [现行入口](<tasks.md#当前状态与执行边界>)

<!-- specs-archive-unit: {"archived":"2026-11-26","body_sha256":"8de75ba94b116ed11aa9c2118abcb6423ccd674e30cc59eaa5b5953290c528ce","current":"tasks.md#当前状态与执行边界","id":"research-r6-r55-implementation-evidence","reason":"R6–R55 为 2026-11-08 至 11-17 逐轮实施/实验记录（观察日志）；当前进度与结论归 tasks，按模型B将逐轮观察外置档案，R1–R5 设计结论仍留在 research.md。","source":"research.md#r6--workflow接入的实际差集与新输入","source_sha256":"cc74f3be41ef4f1cb07b3dfd6ee46a36e1ff982c25ea1a13b9cf727c23e22a96","version":2} -->
<!-- specs-archive-body: research-r6-r55-implementation-evidence -->
```text
## R6 — Workflow接入的实际差集与新输入

本批复用006已完成有限首片及原T001–T024、原typed端口／独立Apply／三行oracle，不重新接纳其主链，也不把原006交接SHA续签为新工件。只验证008新准入、精确组成、原单Cordis准备／截止、分层状态与普通重开消费；没有第二registry、权限中心、资源池或新交接认证。

### 新工件与摘要域

- 通过原固定离线runner构建[本轮worker](<../../.data/logs/008-validation/workflow-integration-worker-20261107.exe>)，未覆盖旧006工件。使用固定Go 1.27.2／SQLite 3.53.4输入；[实际共享Node影像](<C:/Program Files/nodejs/node.exe>)版本为`v24.22.1`，Cordis沿原本地固定3.18.1。新工件不构成末次全源码指纹或独立发行可复现承诺。
- 集成参与Host／client源码后，沿同一固定runner执行`build -o <本批独立输出目录> ./cmd/aboard-host ./cmd/aboard-client`，job `pwsh-95320a1b69534199`退出0，产生新的[Host工件](<../../.data/logs/008-validation/workflow-host-client-build-20261107/aboard-host.exe>)和[client工件](<../../.data/logs/008-validation/workflow-host-client-build-20261107/aboard-client.exe>)及[构建日志](<../../.data/logs/008-validation/workflow-host-client-build-20261107/build.log>)。新目录先拒绝覆盖；该构建记录与上述新worker、原固定ABI／模块／工具链及实际dirty基线一起表述新输入，不冒充旧006工件或全部源字节签名。
- worker影像SHA：`aed153d0eff527f1d488bcc9ced0d7f068c779e762613fa1cee4f6e98bf20258`。
- 执行`packageDigest`：`38c6f5caa1d2892932720cd9db06ef2cc477b858e60ac2d504ef072fdeafa2b2`，严格由原[WorkflowNativePackageDigest](<../../internal/installation/workflow_runtime_product_windows.go>)对完整manifest使用原`ABOARD/WORKFLOW-NATIVE-PACKAGE/1`域前缀生成，保Eino `0.9.22+0a5ca53b9d3b`、commit `0a5ca53b9d3bf7b661dccc863465ec568a421eea`及原ABI／模块／工具链约束，未以影像SHA替代。
- 本次合成ZIP的`artifactDigest`：`d456ca741c31df99073bb0488d31033f1aae3204023c1fa061e24cadbe013993`，仅代表这份原始ZIP字节；不是执行manifest摘要，也不作为未来打包时间或压缩字节必须相等的断言。固定影像及sidecar路径只由Host native配置管理。

### 已运行与不能外推的边界

[独立公开生产端口消费者](<../../tests/assembly/workflow_windows_test.go>)使用真实原Store、受保护本机pipe／当前授权、原8/7创建与OpenOwner、原typed Eino、原候选及独立Apply，未用内部字段、live SQL补种或假执行路由。固定runner命令`test ./tests/assembly -run ^TestAssemblyWorkflowPublicProductionConsumer$ -count=1 -v -timeout=180s -assembly-workflow-worker-image <本轮worker>`在job `pwsh-540a1db5586b45c0`退出0：测试3.08s、包8.902s；[原输出留存](<../../.data/logs/008-validation/workflow-public-production-consumer-20261107.log>)明确为该次已完成输出回填，并非重跑。

实测链：Workflow单域选择／精确预览保存 → 准入前不可调用 → 显式包准入与同key原回执 → 显式技术准备及新generation／状态 → 显式真实Eino有限Run、`旅行杯／容量350毫升／颜色蓝色`独立oracle、原物理终态与结算 → 单独正式Apply → 截止停用、新Run拒绝、旧initiation查询不变 → 已知关闭／重开仍停用 → 新的明确准备 → 再次普通关闭／重开按保存意图重新准备、新generation及原Run历史保持。未注册Agent能力、未建立Knowledge内容／索引，不据此签三域装配或完整V01–V08。

原registry／control／Workflow受影响JS差集31/31通过（job `pwsh-9615dfbee6a540a2`）；另一次合并JS运行中的8个Knowledge组件用例只复用于其自身控制接缝，不代007业务验收。原唯一生成器`generate_protocol.py --check`通过。

新[真实HTTP Workflow消费](<../../internal/transport/http/assembly_workflow_entry_windows_test.go>)仅检验本批新增公开动作，不重复业务Run：精确组成保存／准入／状态／操作查询／技术准备／停用，初次没有execute时403且未生成operation，沿原控制面明确授execute及更换失效session后才准备成功，状态GET不换generation、不重启停用能力、`contentState=not_observed`。job `pwsh-7b5e2fb4395640ef`退出0；该测试1.08s，全部8个`TestAssemblyHTTP`通过、包7.144s，见[直接原日志](<../../.data/logs/008-validation/workflow-http-actions-check-20261107.log>)。影像、manifest与ZIP摘要与上述独立消费者相同，但HTTP配置／请求／权限及原native owner另走真实路径。

[Host CLI原日志](<../../.data/logs/008-validation/workflow-http-host-check-20261107.log>)前段明确2个测试及其子例通过（包6.095s）：默认schema2不变、显式Assembly新建schema7、冷开原身份、既有安装不可借init升级。该文件后段保留HTTP初次缺execute失败，不能把整个旧日志签绿。当前CLI组件20.352s、Host固定sidecar组件15.013s通过；与当前sqlite 3.027s、workspace 0.199s、installation 26.032s的定向结果共见[tasks](<tasks.md>)。无worker标志而跳过的私有actual测试不作为通过；公开消费者的显式worker完整结果独立陈述。

### 失败、unknown及证据复用

- 保留最初fresh安装7误用升级链、FSYNC分类、生命周期cold accepted分类及007并发编译失败。只改008后继精确门／分类；不弱化原DDL、原未知fence或native FSYNC断言，不代改007业务。
- 私有native集成曾已完成Run、独立Apply及停用，随后仅因新观察器错期待`ErrWorkflowAdmission`而退出1；改为原实际`ErrWorkflowRuntimeUnavailable`，保新Run拒绝与旧历史断言，不为错误类包装重跑旧006主链。独立消费者另行验证了本批完整公开端口差集。
- 独立消费者首次pipe名称不符原`aboard-g5-`闭合语法，修的是新fixture输入而非生产安全门；随后一次8/7创建报告原schema/history失败，原合成目录保留、没有重试／修复原操作。增加原operation只读调查后，受共享runner占用影响的尝试未进入Go；后续独立新根通过。该次schema失败原因未据绿灯倒推，仍保原失败，不补签其输入字节等价。
- 新HTTP／Host CLI fixture也曾违反原`aboard-g5-`闭合pipe名规则；修正的是新测试输入，不是生产校验。新增HTTP smoke初稿把配置结构与product类型混用，编译失败保留，仅修测试的真实API调用。随后实际HTTP缺execute返回403：这正是原权限分层，不是产品误拒；测试现在明确断言该拒绝无operation，再通过原安装授权owner显式改grant、原受保护pipe换session后验证成功，未给安装或组成隐含业务权。
- `prepare.lock`占用按实际构建资源局部串行，不删锁、不杀别的会话、不绕固定runner。正常结束、原物理尾、当前callable与旧执行权分开；此闭环不能代真实在途／unknown卸载、30秒所有边界、独立新Host重开、完整替换或跨仓Workbench接收。
- 上述是本仓合成环境中的固定本地工件资格与实际消费，不是正式发行者／许可审核或发布；`LicenseRef-Synthetic008Fixture`不冒充真实许可签认。旧失败、旧006交付快照及原指纹安全网阻断均保留。

## R7 — 恢复原任务后的实际安全差集与局部缺件

本节只补[连续实施授权](<../../.specify/memory/authorization.md#008-continuous-lifecycle-20261107>)下的新输入／结果，不重跑或续签R6的006／T016业务主链。原任务编号、三域与完整V义务不变；以下是原完成输出的摘要，不是重新执行、独立发行签名或Workbench接收。

### R7 等待边界及两个真实客户端进程

[原等待器与原生probe测试](<../../internal/installation/assembly_wait_windows_test.go>)在job `pwsh-2bb3668b8a124a9e`退出0、包7.474s：29.999秒、恰30秒仍活、恰30秒已确认、31秒仍活和调用方取消5分支；注入时钟接收的生产常量始终30秒。另有1.36s实际原worker `--probe`／原单Cordis路径：输出已读取校验，但原consumerDone／calls.Done／completeNative及首次close全套尚未完成；30秒调用方返回同一原操作的preparing，原PhysicalEnded仍为false、原实体／IO claim与OperationCapacity继续持有。不声称OS worker仍活或EOF尚未观察。同key／按原key查询不新探测／发布，异义key拒绝；解除屏障后原观察／Wait与正式确认完成才释放自己的引用。合成根`workflow-caller-wait-4226630048`保留。该次同时通过12个Agent元数据／source pin／未知负例组件，**不代表实际Agent准入或业务消费通过**。

[两OS客户端竞争](<../../tests/assembly/composition_process_windows_test.go>)在job `pwsh-915a120e96b6436e`退出0、测试1.13s／包7.002s：每个子进程沿原保护pipe自行取得仅内存bearer，对同一非空Workflow精确组成、同base发真实HTTP确认，仅一合法revision；原key／按key调查不重复、异义key拒绝，保存不等于安装／准备。原准备已知失败后再安装不篡改先前失败或已存组成，Agent／Knowledge不成为Workflow前置；未再执行Run／Apply。合成根`composition-process-3891645205`保留。

首次竞争观察器把全部stderr当失败，原Go 1.27的165字节sonic fallback警告导致job `pwsh-02ba7547f26c42d9`退出1。仅修新观察器：允许空或这一条完整固定警告，其他字节／stderr读取／Wait／EOF错误仍拒绝，不记录可能含秘密的正文，不改生产路径。旧根`composition-process-2058908890`及原失败保留，不借后来通过补签其原owner收尾。

### R7 独立新Host与实际零业务重开

新建[原固定sidecar JSON](<../../.data/logs/008-validation/aboard-workflow-package.json>)及[原ZIP字节副本](<../../.data/logs/008-validation/aboard-workflow-package.zip>)，既有目标先拒覆盖，输入仍为R6的固定worker／原manifest域摘要／原ZIP摘要；不是新许可签认。原离线runner构建了新的[Host](<../../.data/logs/001-validation/assembly-lifecycle-host-inspect-20261107.exe>)，未覆盖R6及旧006工件。

[独立Host实际测试](<../../tests/acceptance/assembly_lifecycle_windows_test.go>)在job `pwsh-dd282a608c1b492c`退出0、测试3.33s／包4.231s。原Host1按原console关闭、Wait／EOF／native Store关闭结束后，独立Host2以不同PID／birth、原保护pipe取得新token、当前原主体／权限、独立epoch正常open：保存组成／intent保持，已知启用者重新准备并取得新generation，停用者保持停止；四轴分开、内容not_observed，重复GET不准备。原记录及Agent／Workflow Run、Apply、模型与索引计数核零；不声称持久legacy token因Host换PID自动失效。旧T016业务证据复用，没有再跑006主链。

此前job `pwsh-e1ebe8cabbe94fce`实际到Host2 inspect后409：发现[原只读检查](<../../internal/workspace/inspect/directory_windows.go>)只认旧已知组合。仅补精确schema7／format8及唯一OpenAPI InspectionView的format8，保tenant、原lease／scratch只读验证、DDL／原首次close检查，不接受任意更高版本。新Host工件重新构建。随后job `pwsh-0990590a3b654e7a`在冷GET期望200处退出1：这些原API须已有OpenOwner，真实语义为409／WORKSPACE_CLOSED，不能为了成功状态暗开或激活。新观察器改为明确检查该原拒绝，再单独正常open并核四状态／历史／计数，未放宽生产行为。两次原Host2未获完整结束证明的失败依赖根继续保留；本次新根通过不补签它们的Wait／EOF／Close。无flags导致的skip及共享runner占用导致未进入Go的尝试也不计通过。

### R7 受影响协议及检查组件复验

job `pwsh-d32ab7ed967d487a`中原只读inspect包通过42.918s，但协议包退出1：4处旧fixture仍按原profile上限／70操作断言。定位后只修当前负例输入与独立期望：Principal合法7／超界8、native client合法3／超界4；共享183例只更新这一条超界原始字节及其新测试摘要，保其invalid及其余182例不变。操作数固定为86（原70＋5 Knowledge＋11 Assembly），另核16个新增精确身份与重复ID，不动态接受任意路由；未修改生产校验、旧Agent模型／工具／frame配额或增加业务权。

独立原runner重验协议包job `pwsh-ec60cbbefb7549c9`退出0、6.601s；同一183条共享字节的TypeScript消费者定向复验job `pwsh-233bb7facb014e35`退出0、183/183通过、0失败／跳过，301.5101ms。只证明当前字节／schema差集，不代Agent业务或全部JS测试；前次组合命令整体失败如实保留，未重跑已验inspect或R6业务。这里的新合成字节摘要不是原安全网阻断的源指纹复试／补签。

受影响只读analyze已结束：27 FR／11 SC均仍映射原26任务，无宪章冲突／unmapped；Agent完整inventory预算为局部HIGH技术假设冲突，须先修相应原设计再实施该分支，协议fixture MEDIUM已在退出只读阶段后按上述结果修正，不为此重开规格或暂停无依赖任务。全域文档首次检查job `pwsh-a77238f28e04480b`退出1：56文档、1 ERROR、0 warning、1706 unverified、185 task_difference_rows。唯一错误是[007原任务:157](<../007-knowledge-first-slice/tasks.md#L157>)仍指旧“主Host最小闭环前”fragment，而该页:88已改“完整首片仍未完成”；归D原owner，本会话未代改或吞失败，不把它当008无依赖工作的全局前置。当前批收尾仍运行同一base全域检查，原结果见tasks所链当前日志；组件通过不代结构门，结构门也不代业务V。

### R7 Agent原设计预算冲突与Knowledge局部依赖

T015不是等B发行。只读核固定Pi1.5.0／Eino0.9.22及原aboard-agent-runtime/1、实际Node24.22.1、Cordis3.18.1和原lock3：90个非root精确package location均存在且版本一致。限定这些location（嵌套node_modules按各自lock location单计）及12个部署输入／固定Node，完整inventory为10,902文件／163,608,675字节。按真实路径／大小与64字符摘要字段宽度计算，files数组下界2,098,311字节；ZIP中央目录最小1,406,015字节，分别超过当前262,144元数据限额至少1,836,167及1,143,871字节。文件数／展开字节及各npm元数据预算未超，不是缺包、版本不符或B发布阻断。

这是原技术假设的实质冲突，已报告本plan原owner：**没有截闭包、造ZIP／摘要／准入／ready或自动提限，也未建输出artifact**。当前[Agent准入原语](<../../internal/installation/assembly_agent_package_windows.go>)及[原runtime接缝](<../../internal/installation/assembly_agent_runtime_windows.go>)仅有上述组件结果；仍待完整有限发布描述／文件inventory预算方案、真实持久prepare原操作／公开动作及实际消费、不同真实core替换。Source pin关联只持有原输入／实体资源，不是第二registry、current真值或权限。

D实际仅USearch路径可核，FAISS枚举不等于交付第二实现；当前Query会Embedding、Derive会建立模型／索引，不能拿来作008无业务prepare。T017仍待真实窄资格端口／固定闭包与原D义务，只阻该任务及相关完整联验，不阻已独立Workflow和可推进的Agent。没有改007业务／借D下载权限，Workbench仍由其会话接收。卸载所需Host拥有的物理安装字节与卸载事实尚未落；不得删除固定源worker／源ZIP冒充卸载，也未改001–007或分配schema8。所有历史unknown、指纹安全网阻断和完整V未验范围保持。

## R8 — 完整inventory技术修正与真实资格化差集

R7保留当时的反证及未验结论。本轮按原[设计3.3](<plan.md>)／[任务差集](<tasks.md#t002完整inventory必要技术差集沿原编号不重新规划>)先修预算混同，显式进入plan／tasks／只读analyze后再回implement；27 FR／11 SC仍映射原26任务，设计复核无CRITICAL／HIGH，**不表示新实现或产品V已过**。不重开规格、不另生成规划、不改001–007或分配schema8。

### R8 公开描述与原生完整输入分层

唯一OpenAPI新增完整inventory与严格引用DTO，原生成链仍只有同一Go／TS消费者，没有新增业务路由。公开manifest／catalog／preview仍256KiB；小包内联保持原行为。引用形式必须files=[]，只含版本1、SHA、精确字节／文件数／ZIP目录字节，不含原生路径／URL；Host原生配置冻结完整JSON并严格核精确长度、摘要、版本、数目及全部路径／大小／文件摘要。完整JSON与ZIP中央目录各8MiB，文件65,536、Agent展开512MiB、npm元数据4MiB以及原业务／30秒／即时容量限制不变。缺完整字节／双清单／不符引用拒绝，无reference-only成功或截lock fallback。

[完整清单原校验](<../../internal/assembly/artifact_inventory.go>)和[边界测试](<../../internal/assembly/artifact_inventory_test.go>)沿原ZIP raw hash首尾、逐文件hash／CRC、原路径与模式／借用Reader规则，引用目录在调用zip.NewReader前核边界及精确字节。job `pwsh-5c5d43c76c274ce5`退出0、Assembly全包5.950s，包含原解析／ZIP负例及新16类pre-IO拒绝、JSON与真实ZIP目录8MiB−1／恰满／超1、内联256KiB隔离；不证明安装缓存或Agent消费。

[共享24条原始字节](<../../tests/fixtures/assembly_inventory_vectors.json>)分别经[Go消费者](<../../internal/protocol/assembly_inventory_contract_test.go>)及[JS消费者](<../../tests/fixtures/verify_assembly_inventory.mjs>)复验：job `pwsh-c435a02d628e4497`协议全包退出0、6.683s；job `pwsh-f6b62bcd4ca04b12`退出0、24/24、0失败／跳过、152.1161ms。覆盖双形式、空／null／错类型、双清单、未来版本／精确上界／超界、未知字段／原生路径、重复字段与尾随值。每例SHA只固定这组新合成raw bytes，不是源指纹补签；schema接受不等于文件可信、准入、准备或业务授权。原generator --check通过。

### R8 真实Agent资格化及未闭门

新[实际完整输入fixture](<../../internal/installation/assembly_agent_actual_windows_test.go>)只取明确固定Node、部署文件与原lock3的90个非root location，使用原native source pin在hash／复制前持有，目标为完整新ZIP／inventory、schema7原installation.operator／原安装operation、原key与满原ordinary容量下零重放；没有Node执行／Session／Run／模型／索引／Apply，也不声称正式发布或许可证明。**首次执行job `pwsh-a2c9f8edc07c4a96`退出1，未进入fixture**：[原日志](<../../.data/logs/008-validation/inventory-agent-qualification-20261107.log>)记录当前新共享测试输入编译失败，而非沿用旧007阻断：Knowledge Host helper以WorkspaceID索引原agentRuntimeEntityKey、引用当前process不存在的stdin／stdout／cmd；另Knowledge query fixture比较protocol.Digest与string。失败后定向元数据观察到这两个文件随后变更，尚不能据此判全部接口已对齐；本会话没有代改007、排除测试或换旧源码，未生成／签认实际Agent artifact／准入。随后观察到这些具体错误字段／比较已由相关输入修正，才发起job `pwsh-36f3e737b894431e`；该次在原prepare.lock独占预检退出1，未进入Go／fixture，未创建新artifact／安装operation。观察到另一会话Go进程仍持有共享runner，未删锁、抢占、排队或绕过；只待真实资源变化后沿同一原runner执行差集，不重跑006／T016业务，也不据此把D整体完成设为前置。

T010审阅确认还缺Host拥有且实际供Workflow消费的安装字节、原安装操作的物理实例／卸载事实、完整而非按工作区授权过滤的登记枚举及关闭库引用／风险读取。必须沿原安装owner、原Lifecycle／实体／容量核所有组成、在途和unknown；agentRuntimeEntity.Wait会停止共享实体，不是无副作用排空观察。未实施缓存／删除／新schema；不得删除源worker／源ZIP或以停用／RAM消失代原物理尾，历史删除后的读取也仍未验。

## R9 — 完整登记与受信闭库引用前置（首次编写记录，后续复验见R10）

本轮沿T010／T019／T025原范围，只补已有数据的必要读取，不选schema8或新profile、不建缓存／卸载操作，不删除固定源image／ZIP。[原设计5.3](<plan.md>)补清两个证据边界：客户端可见页不是全部实际引用；查不到元数据不等于所有实际尾结束。

[安装登记页](<../../internal/storage/sqlite/assembly_registration.go>)复用原directory_registration、installation_identity及packageAdmissionActor：当前安装owner／session／版本在原只读事务前后核验，按UUID keyset每页1–100及lookahead返回脱离连接的数据，不按工作区grant、trusted roots或registered状态过滤。原schema只有pending／registered，两者都保留；非本安装tenant不返回。扫描／关闭／授权／回滚失败清空整页。页与页之间不是稳定集合，不代原包级卸载意图及并发登记／组成／准备的栅栏。

[Workflow闭库证据](<../../internal/storage/sqlite/assembly_workflow_references.go>)是受信storage端口，须由原安装operator和原生闭区／目录身份冻结的controller调用，不能伪造工作区principal或走公开history扩权。本函数不创建OpenOwner／epoch／Kernel、不调用entity.Wait、不执行／修复／结算：保留仍选中的包（即使停用）、原组成未决、旧修订／其他主体accepted或unknown的生命周期，以及按原执行manifest摘要读取的Run逻辑／持久／效果／物理／settlement风险。分发ZIP摘要不与执行摘要混同；已知终结、ended／released且无其他unknown的纯历史不永久扣可执行字节。单个风险见证足够拒绝；无见证不是删除许可，仍须完整稳定登记及全部真实实体／原尾证明。

新[登记测试](<../../internal/storage/sqlite/assembly_registration_windows_test.go>)编写205行／100–100–5、无工作区grant、全部合法状态、当前owner负例、lookahead错误清空、query_only与原表／预算只读；外tenant为明确合成FK关闭注入并在读取前恢复约束，不改生产schema。新[引用测试](<../../internal/storage/sqlite/assembly_workflow_references_windows_test.go>)编写停用仍选用、旧修订／其他主体未决、跨16行页寻找原关联、已知历史不永久持有、撤权／scope／取消及12组Run风险轴和摘要域。Run状态向量只在各自新合成数据库中设置，不是实际物理结束或清理真实unknown的接口；上述测试尚未执行，不能签任何完整V。

### R9 实际命令与首个失败

Go进程退出并不证明共享prepare.lock已释放。job `pwsh-99aa990c7c2548a5`仍在独占预检退出1，未进入实际Agent fixture。随后新读取差集job `pwsh-0102bb5ddb724af6`实际进入原runner，但在本次新代码编译退出1：[原完整输出](<../../.data/logs/008-validation/assembly-reference-prerequisites-20261107.log>)为`assembly_workflow_references.go:58:14: assignment mismatch: 2 variables but protocol.ValidateJSON returns 1 value`。这是本会话新调用错误，不是D或旧007失败；已改为实际单error返回并保留错误，未弱化校验。该命令因编译失败未执行组件，后续实际Agent资格化分支也未执行。

修正后的job `pwsh-38f8cee40b844367`再次在原独占预检退出1，未进入Go／fixture，未产生该次组件或Agent新artifact／安装operation。原锁／其他进程未删除或终止，没有排队、裸Go／旧源码／排除测试／改等待额度。两个读取实现及修正后编译、实际完整Agent资格化在该批结束时仍未验证；后续当前输入的结果见R10，不将此历史失败沿用为当前阻塞。原T016有效范围、历史unknown及指纹阻断均保留。

<a id="r10-agent-package-qualification-and-reference-recheck"></a>

## R10 — 当前源码的真实Agent包资格化与引用读取复验

沿原实施授权直接执行现成资格化fixture，不再以独立的T010引用读取测试成功作为T015包资格化前置，不重开规划或重验006／T016。先前Knowledge接口编译失败／共享runner占用均作为历史记录保留，当前结果由实际原runner编译和执行区分，而不是凭进程消失或旧日志继续等待。

### R10 本地完整Agent包实际结果

job `pwsh-b2347a6a9a7145ae`经原固定离线runner执行现有Agent组件及`TestAssemblyAgentActualLocalPackageQualification`，退出0；[完整输出](<../../.data/logs/008-validation/agent-qualification-current-20261107.log>)记录实际case 8.50s、installation包8.753s。当前整个installation测试包编译成功，排除了R8所列历史Knowledge类型／process字段错误仍阻塞本次资格化的假设，没有代改或排除其测试。

新受控合成输入保于[本次输入目录](<../../.data/logs/008-validation/agent-fixed-input-2164044799>)，[实际公开描述](<../../.data/logs/008-validation/agent-fixed-input-2164044799/artifact.json>)及[目录](<../../.data/logs/008-validation/agent-fixed-input-2164044799/catalog.json>)均由当前实际字节生成：90个npm location、10,902个文件、83个实际license文件，展开163,609,716字节；完整inventory 2,098,337字节、ZIP中央目录1,406,015字节，公开描述500字节、目录1,332字节。完整清单与ZIP不截断，原source pins、逐文件摘要／CRC／路径／lock及Node image资格均沿原代码核验；未加容量或超时。

三个独立摘要：raw ZIP `aba7b80ccb789e117081880221ec5e51ed001b4179dd4c778a44561815d45d0a`；完整inventory `ba11cb3da0fd47f6c62ec78d89eef0b2b1b9c4bf19c05be2b4c8c001445320aa`；语义catalog revision `6302646cb6b901e757de23d71bd45a4f0ad1b0c47a403a0be963f7d71c758f30`。这些是本次新artifact数据，不是旧源指纹补签。原schema7／原protected-pipe安装operator／原package-admit操作完成，按原operation调查与填满63个原ordinary位置后的三次同key返回仍为同一旧事实，不重做物理准入、不新增计数。原资源首次关闭已知，无workspace／Node执行／Session／Run／模型／索引／Apply；不是prepared或callable。

这是合成本地Pi包的实际资格化，不是私有源码0.0.0的发行，不代publisher／完整许可审核或正式发布。旧边界与全部metadata/source-pin负例同次通过；三域整体、不同真实core替换及物理卸载不借此签过。

### R10 独立引用前置复验及下一实际缺口

job `pwsh-ad1237a90d524f44`随后独立验证现成引用读取差集，退出0、包9.456s；[原完整结果](<../../.data/logs/008-validation/assembly-reference-current-20261107.log>)覆盖8项登记测试及其当前身份／边界负例、205行keyset完整页与原客户端过滤不变，以及停用仍选用、旧修订／其他主体／跨16行页的未决关联、12组Run状态轴／摘要域、scope／撤权／取消。R9自身返回值调用修正现已实际编译并通过该组件；这不是排空／卸载成功，也不把合成状态向量当物理结束。

R10当时的下一Agent缺口落在真实接口：[prepare原语](<../../internal/installation/assembly_agent_runtime_windows.go#L17-L25>)要求先持久化原accepted动作，当时只有private原语、没有Agent持久动作与公开准备／消费接线；不能用测试回调假造原操作或把准入直接签成ready。其后native原动作接入的实际结果见下列R11，公开消费等未闭门不因此消失。T010仍须真实owned字节、原包级栅栏／稳定完整引用、原生闭区与全部实际尾及卸载后历史。原T016、验收强度、unknown、指纹安全网与数据／费用／外发边界全部保留。

<a id="r11-agent-original-native-preparation"></a>

## R11 — Agent原动作持久化与真实原生准备

### R11 有类型原事实与共享保护

在原T005／T007／T008／T011／T015内补[Agent有类型生命周期](<../../internal/storage/sqlite/assembly_agent_lifecycle.go>)、[原工作区owner](<../../internal/workspace/assembly_agent_lifecycle.go>)、[原数据库接线](<../../internal/installation/assembly_agent_records_windows.go>)及[native准备服务](<../../internal/installation/assembly_agent_prepare_windows.go>)。复用schema7原表、原operation key／事务／retention／原capacity及唯一Cordis；没有schema8、新ledger、第二registry或Agent／Workflow通用业务协议。完整canonical input区分有限domain，保持原Workflow摘要与结果字节；旧unknown和实际物理栅栏仍全局有效，不把按domain调查变成冷恢复许可。

job `pwsh-1391975aae984a07`原runner定向`^TestAssembly`退出0，[完整存储／owner输出](<../../.data/logs/008-validation/agent-shared-lifecycle-storage-20261107.log>)记录sqlite 18.180s／workspace 10.341s。覆盖新Agent原操作／冷schema、混合17行分页／跨主体、跨domain key排他、unresolved分域不绕物理栅栏、冷accepted与unknown不可接管、当前与迟到撤权／quota／只读、严格有类型结果及11组冷篡改；原Workflow canonical／原COMMIT故障／unknown／retention与完整引用读取也同次通过。新owner的control查询在容量满时仍可调查；仅纯新准入拒绝可转ordinary，混合uncertainty不能fallback。

首次独立owner命令 `pwsh-8089f146abcd423f`退出1：新负例把合法wire identifier `unapproved`误作非法，报告`invalid observation accepted <nil>`。原schema grammar允许该名称，metadata合法不等于provider已配置或已获权。只把新负例改为含斜线的`invalid/runtime`后复验；没有缩窄生产grammar或新增provider权限白名单。该失败不是产品放过未经授权provider的证据，原失败未抹去。

### R11 真实Node／Pi准备与关闭

job `pwsh-c0d8211cf2a34c10`经原固定离线runner执行[新native fixture](<../../internal/installation/assembly_agent_prepare_windows_test.go>)，退出0，case 7.12s／installation包12.989s；[原完整结果](<../../.data/logs/008-validation/agent-original-native-preparation-20261107.log>)与[新合成根](<../../.data/logs/008-validation/agent-preparation-native-163335307>)保留。直接复用R10已资格化的完整artifact／inventory，不重建、不把旧清单下界当实际SHA；加载前仍重新核原部署字节及source pins。固定Node 24.22.1、Pi 1.5.0、原`aboard-agent-runtime/1`与同一Cordis 3.18.1接缝，未借B整体发行作为前置。

新schema7安装／8-7工作区、原protected pipe和当前明确授权下，保存组成不准入或启动；缺包的首次prepare先形成真实failed原动作且无entity／pins，随后准入包也不重做该旧key。新原动作 `008a0000-0000-4000-8000-000000000005`先accepted再实际准备，确认generation `625bfe1d-e007-42ff-b3a2-2175763b5a50`、精确原分发包及原selection。按原动作查询与填满ordinary容量后的三次旧key查询仍同事实／同generation，异义revision拒绝；只有Agent记录时Workflow观察不误解其domain。

该case未请求Session／Run、模型、索引或Apply；观察原wire无Run／pending请求，不据此签完整业务计数矩阵。原CloseWorkspace／WaitClose、复合entity／source首次关闭及Store收口均已知；无强杀、清理unknown、删除源码或副作用脚本。确认的native准备事实不是持久通行证或公开callable状态。

R11收口时仍未交付Agent公开准备／查询／CLI及真实业务消费者、普通Agent重开和不同真实core替换；后续有限公开控制消费见R12，不据此勾选T015或完整V。T010 owned缓存／物理卸载、T017实际D资格仍按原局部门推进。原T016及其业务证据保留，本批未重跑006／T016业务或扩大数据、模型／外发、费用、跨仓、发布及指纹权限。

<a id="r12-agent-public-actions"></a>

## R12 — Agent有限公开动作与实际HTTP消费

### R12 接口、原事实与当前输入

原T013／T014／T015增加四个严格动作及原CLI命令，语义见[原设计6.4](<plan.md>)，字段／路由唯一owner为[OpenAPI](<../../contracts/openapi.json>)。新[公开投影](<../../internal/installation/assembly_agent_public_windows.go>)复用R11 native原动作，不以历史confirmed表示当前callable；正式state与原owner观察的pending／settled／unknown分轴。[原HTTP](<../../internal/transport/http/assembly.go>)及[原CLI](<../../cmd/aboard-client/assembly_windows.go>)保持当前授权、scope／actor／原key／revision／包关联和一次POST，GET无factory／准备。没有业务路由自注册、第二权限／registry／资源池、schema8或旧迁移改写。

生成消费者字节改变后，没有把R10旧包当当前输入。job `pwsh-715a616b0a6e4d4f`用原固定离线runner重新执行完整真实资格化，退出0，case 9.05s／installation 14.940s；[原结果](<../../.data/logs/008-validation/agent-public-current-package-20261107.log>)及[新完整本地工件](<../../.data/logs/008-validation/agent-fixed-input-147714464>)保留。90个npm location、10,902文件、83许可文件、展开163,616,543 bytes；完整inventory 2,098,337、ZIP目录1,406,015、公开描述500、catalog 1,332 bytes。实际ZIP SHA为`f9b6a84a29ec2360ecdacad109b2a8df0c49a28b484a0daf30965b8b7880ea45`，inventory SHA为`2b669bde7579c444ffd5587a9395e40c827980a9f8126fd38c0ff1e8ab86838f`，语义catalog revision为`f54a00ac54cace213d75b14857022f7c98b31f8482b457bed7d008f45126ac36`。这些是新受控实际输入，不补签旧字节、发行者或完整许可审核；合成包标识和LicenseRef仍不等于正式发行。

### R12 实际检查与失败边界

- 最初 `pwsh-7f0622c99def4dc8`失败于原prepare.lock独占打开，尚未执行Go／资格化，也未创建该命令预定log或新工件。后续实际Go进程退出仍须原正面lease检查；未删锁、强杀、排队绕过或借旧包。
- `pwsh-119866b6a4794f81`编译失败：生成的空字符串常量与`AssemblyAgentOperationViewFailure`类型同名，[失败原输出](<../../.data/logs/008-validation/agent-public-components-20261107.log>)保留。定向读取期间实际检测到生成器及产物已更新为`Empty`后缀，本会话未覆盖该变更；随后唯一生成漂移检查通过。`pwsh-1186d20282bf4a75`又暴露本会话公开投影的`int`到生成`int64`字段赋值错误，只作显式转换；该次[完整原输出](<../../.data/logs/008-validation/agent-public-components-recheck-20261107.log>)同时记录protocol 0.261s通过，不能把整命令写成通过。
- `pwsh-ad3408b2ce9e4e80`发现新HTTP fixture把`protocol.UUID`直接传给原`WaitClose(string)`；只修测试参数转换。[原输出](<../../.data/logs/008-validation/agent-public-adapters-20261107.log>)内CLI 5.898s及八组新增CLI保护／原CLI差集均通过，但整命令因HTTP编译失败退出1。修后仅重验HTTP：`pwsh-3a0f753ff5a44440`退出0、6.173s，[原HTTP组件输出](<../../.data/logs/008-validation/agent-public-http-components-20261107.log>)含新两组有限dispatch／原结果关联及原保存／路由保护；未给实际工件flags的Agent／Workflow实际case明确skip，不当实际消费通过。
- 当前[18组共享原始字节](<../../tests/fixtures/assembly_agent_vectors.json>)经Go及[当前生成JS复验](<../../.data/logs/008-validation/agent-public-wire-node-current-20261107.log>)通过；90个固定operation及四个新增ID、未知字段／native path／秘密输入、重复JSON、原pending／unknown、禁止opaque handle／callable／raw error等保护保留。字节／CLI组件不授native权限、当前ready或业务交付。

### R12 原HTTP真实消费、关闭与剩余门

job `pwsh-d2c59cf278164826`执行[新实际消费者](<../../internal/transport/http/assembly_agent_entry_windows_test.go>)，退出0，case 5.98s／HTTP包6.143s，[完整输出](<../../.data/logs/008-validation/agent-public-http-actual-20261107.log>)保留。原Store／新schema7、原protected pipe／HTTP处理器和当前完整工件下，保存及安装准入均不能取得execute；原控制面显式授execute并重建当前session后才首次准备，确认精确包与generation `01397e2f-222a-474b-a1b0-006ae5a14212`。原GET／同key及合法不同transient epoch仍同事实／generation，异义revision拒绝；撤销execute后POST拒绝，有read的原历史仍可读，跨区拒绝；原CloseWorkspace／WaitClose复合Node／source关闭已知。未请求Session／Run、模型、索引或Apply，不签完整业务计数／拒绝矩阵。

新[Host](<../../.data/logs/008-validation/agent-public-client-build-20261107/aboard-host.exe>)／[client](<../../.data/logs/008-validation/agent-public-client-build-20261107/aboard-client.exe>)由原runner构建成功，job `pwsh-a62d547741a24f4e`退出0，[构建log](<../../.data/logs/008-validation/agent-public-client-build-20261107/build.log>)与旧产物分离。构建不是实际CLI进程端到端交付、默认Host包输入加载或Workbench接收。T015与完整V仍未闭；当时下一步为原8/7 Agent业务owner及实际prepared消费，后来该子范围结果见R13，不把本段未验状态当当前阻塞。产品输入接线／CLI消费、普通重开与不同真实core、实际owned缓存／卸载及D资格仍按原局部门推进，不等待B整体发行、不重跑无关006／T016、不清理原unknown。

<a id="r13-agent-prepared-business-consumer"></a>

## R13 — 2026-11-08：精确8/7 Agent原业务消费

### R13 原owner、输入与首个真实缺口

沿原T005／T007／T008／T013／T015，只补既有[业务profile](<../../internal/workspace/agent_sessions.go>)、Definition、Provider访问及typed预览的精确5/4或8/7配对。新[原publication观察](<../../internal/installation/assembly_agent_business_windows.go>)在8/7只核当前组成／intent、当前epoch、原confirmed Agent动作、精确包／selection／generation与仍被原entity持有的source；不借旧factory补启动。新[同事务准入](<../../internal/storage/sqlite/assembly_agent_business.go>)沿原Session／Run写链再次核同元组、其他主体未决及跨domain分页；原initiation key调查仍先行。Session的`AssemblyGeneration`仅为瞬时核对，不进入正式绑定／语义摘要。设计见[原4.4](<plan.md>)，没有新迁移、registry、权限或资源池。

Go-only改动未改变部署Node输入，复用R12实际资格化的[完整工件](<../../.data/logs/008-validation/agent-fixed-input-147714464>)：ZIP `f9b6a84a29ec2360ecdacad109b2a8df0c49a28b484a0daf30965b8b7880ea45`、inventory `2b669bde7579c444ffd5587a9395e40c827980a9f8126fd38c0ff1e8ab86838f`，Node 24.22.1／Pi 1.5.0／Cordis 3.18.1。加载前仍按原native source pins验证当前部署；没有重打包、改签旧字节或正式发行／许可主张。

### R13 受影响检查、真实失败及最小修复

- 首次 `pwsh-b19dd8fa1d3d4cce` 的[原输出](<../../.data/logs/008-validation/agent-business-owner-storage-20261108.log>)保留：新SQL fixture把`protocol.Revision`直接传给string参数，修正测试显式转换；该次workspace 5.966s中四组新profile保护及原Agent分支通过，但旧directory测试把已知format6误称future，整命令失败。只把future负例改为9，另保留已知6配错Agent digest的拒绝，未修改生产格式集合。一次其后命令失败于原prepare.lock，未执行Go，未造log／工件；真实资源变化及原正面lease后才重验，没有排队、删锁或绕过。
- `pwsh-8af315e8f1594336`退出0，[当前SQL／受影响directory输出](<../../.data/logs/008-validation/agent-business-owner-storage-current-20261108.log>)为sqlite 45.785s、唯一修正directory case 0.154s；新四组Agent业务准入、Definition 4／7 typed-kind及原相关存储／COMMIT／cold／容量保护通过。含17条较新Workflow记录分页不能遮住Agent准备、其他主体新accepted必须阻新业务，transient generation不改Session摘要。此前已过的四组workspace profile不重复全跑。
- `pwsh-5839e09d88064b34`退出0，[旧5/4真实native producer定向差集](<../../.data/logs/008-validation/agent-business-legacy-producer-20261108.log>)case 0.76s／包0.935s，保原发布、当前权／epoch／runtime／定义、原key及已终结代拒绝；不重跑005主链或006／T016。
- 首次真实HTTP `pwsh-05bed61a546843ec`在原Provider binding返回400，尚未进入业务；[失败原输出](<../../.data/logs/008-validation/agent-business-public-actual-20261108.log>)保留。实际原因是[原WithAgentAccess](<../../internal/workspace/agent_access.go>)仅接纳5/4，最小补8/7准确配对，新增profile／stale epoch／撤权／队列截止保护。`pwsh-358fd7c12b9c4552`的[原复验](<../../.data/logs/008-validation/agent-business-public-recheck-20261108.log>)内新Provider组件5.785s通过，但HTTP又在typed Agent预览返回501，整命令仍失败。
- 第二个真实缺口是[原PreviewResource](<../../internal/workspace/resource_preview.go>)已接受8/7一般profile，但typed Agent元数据仍硬限schema4；仅补7，其他profile仍拒绝。新增typed预览准确配对、baseline／当前权保护，`pwsh-58cd47de04e0437f`退出0、workspace 5.768s。以上失败保原root／原记录，未强制清理未知实体或peer，后来的新根成功不倒填早先尾证据。

### R13 新公开业务消费者与保留门

同一 `pwsh-58cd47de04e0437f`随后执行[实际HTTP业务消费者](<../../internal/transport/http/assembly_agent_business_windows_test.go>)，退出0，case 8.07s／HTTP包8.236s；[完整原输出](<../../.data/logs/008-validation/agent-business-typed-preview-recheck-20261108.log>)保留，新根为[assembly-http-2766594775](<../../.data/logs/008-validation/assembly-http-2766594775>)。原fresh7／8-7 Creator、protected pipe／当前权、原DPAPI provider及本地TLS合成模型下，正式Agent定义由原预览、明确保存及frozen读取确认；保存／安装但未prepare时Session请求拒绝、原调查不存在、模型计数零。显式原prepare后，一次Session／Run沿实际generation `d5835b38-ab49-4143-879e-0de08da5566a`完成两次本地模型步骤和一次`QueryBusinessState`；正式四条消息／工具结果／原initiation调查可核，同key不增模型调用、不换代或重放，原Workspace复合关闭／WaitClose及peer结束已知。

这是一个真实原公开业务闭环，不是原多轮／全部工具验收：当时未签完整三轮、其他两个工具／独立Apply、多主体全负控、普通Agent重开、不同core、实际CLI进程／产品输入加载、物理卸载后历史或完整三域V。没有真实外部模型、费用、跨仓／发布、源码目录冒充包或unknown清理；T015仍不勾选。后来的Host输入／CLI子范围见R14，不能倒填本段原输入与尾证据。

<a id="r14-agent-host-input-and-native-cli"></a>

## R14 — 2026-11-08：受信Host输入与独立原生Agent CLI

### R14 最小接线及组件差集

沿原T013／T014／T015，把可省略的受信本地分发目录接入[同一Host启动链](<../../internal/host/runtime_windows.go>)及原`ConfigureAgentAssemblyPackage`，实际字段与首次Close未知保护见[设计6.5](<plan.md>)。固定manifest／完整inventory仍为256KiB／8MiB，省略零IO、显式缺失／损坏先于服务入口拒绝；目录不是owned缓存，配置不准入／准备／授权。不改registry、资源池、schema、公开契约或官方helper。

- 新[Host输入组件](<../../internal/host/agent_assembly_product_windows_test.go>)首次[原输出](<../../.data/logs/008-validation/agent-host-input-components-20261108.log>)退出1：配置／字节／错误输入与原Workflow保护通过，但本会话借用的合成Store helper用了`missing-node.exe`，违反原exact `node.exe`要求。仅改新fixture basename，生产gate不变；[Store差集](<../../.data/logs/008-validation/agent-host-input-store-recheck-20261108.log>)退出0、6.161s，四组新建／重开、配置／省略均通过。随后仅强化完整引用负例（缺字节、非regular、合法JSON同长度但错误SHA），[单项复验](<../../.data/logs/008-validation/agent-host-input-complete-bytes-20261108.log>)退出0、5.890s；不把这些组件当真实准备。
- 原[客户端观察](<../../internal/workspace/client_open.go>)仍硬限2/1、6/5，是独立的准确8/7 publication缺口；仅增加已分配8/7，不泛放profile。新增[配对及原当前权／epoch／截止保护](<../../internal/workspace/assembly_client_open_test.go>)与原ClientOpen全部受影响观察／发布／容量差集通过，job `pwsh-faeb1ec54263467a`退出0、6.803s；[同次原输出](<../../.data/logs/008-validation/agent-client-profile-components-build-20261108.log>)及新[Host](<../../.data/logs/001-validation/assembly-agent-cli-profile-current-20261108/aboard-host.exe>)／[client](<../../.data/logs/001-validation/assembly-agent-cli-profile-current-20261108/aboard-client.exe>)构建成功。保留原普通队列、双Validate、当前权／签名时限／发布原尾，不以该修改推断旧schema错误原因。

### R14 真实失败、输入漂移与新资格

[原生消费者](<../../tests/acceptance/assembly_agent_cli_windows_test.go>)复用原cold owners、protected client、独立产品影像核验、原CLI child与首次Wait／EOF／Close，不放宽001诊断产物目录guard、不另建驱动。setup仅以原Creator／DAO保存Agent组成与显式授权，原Store已知关闭后才启动独立Host；不在setup准入／prepare。

- 首次[CLI输出](<../../.data/logs/008-validation/agent-native-cli-actual-20261108.log>)退出1，命令未发出：本会话漏了原`open --registration-version`必填项；只补原登记版本1，未改生产grammar。第二次[原输出](<../../.data/logs/008-validation/agent-native-cli-registration-recheck-20261108.log>)退出1，旧native产物在open返回409／`UNSUPPORTED_SCHEMA`。没有猜测或修改schema来求绿；准确观察gate及当前重新构建后，下一次原open成功。旧输入／根和失败保持原样，未补签其尾或声称已唯一归因旧schema错误。
- 此后[实际输出](<../../.data/logs/008-validation/agent-native-cli-profile-recheck-20261108.log>)仍退出1：open已成功，但原包准入503／`CAPABILITY_UNAVAILABLE`。定向核到[部署生成JS](<../../bindings/host_runtime.mjs>)在2026-11-07 16:55:26 UTC已更新为260,448 bytes，晚于R12工件15:48:50 UTC；旧完整inventory不再代表当前部署。未回滚并行变更、放松source pins或把旧f9工件重标当前；所有上述失败根仍保留，不强制停止或重派其unknown资源。
- 原资格化job `pwsh-6628dff9d4f943d4`退出0、case 9.40s／包15.281s，[原输出](<../../.data/logs/008-validation/agent-native-cli-current-qualification-20261108.log>)生成[新完整输入](<../../.data/logs/008-validation/agent-fixed-input-2308088959>)：90 npm locations／10,902 files／83 license files，expanded 163,619,122、inventory 2,098,337、ZIP central 1,406,015 bytes。raw ZIP `0f72a019b77808bf5c0485ec4e09e5f7645722662bb3b8206528b1f45bd0f972`，inventory `2ef724d3c3629cfbdd721aed2da93c2fe442a68f6779aa37fb4d349c5e9b1b18`，catalog `4b84fa1ab55571eef5da260259cbf99cc6f6dfd703c903e37b77c57d74d79cb5`。Node 24.22.1／Pi 1.5.0／Cordis 3.18.1及原完整资格、安装actor／原key／满ordinary容量保护不变；仍是合成本地LicenseRef包，不签发行者／完整许可或发行。

### R14 独立进程实际闭环及未闭门

用上述当前独立Host／client与新精确工件，job `pwsh-a2a802aa5a0444c3`退出0、case 9.81s／包15.688s，[完整输出](<../../.data/logs/008-validation/agent-native-cli-fixed-current-recheck-20261108.log>)及[新根](<../../.data/logs/001-validation/t023-3511846628>)保留。实际protected CLI依次核目录中的精确包、原8/7 open、显式安装准入／按原operation调查、显式prepare及3次查询＋3次同key不同合法transient epoch重复，均是同一confirmed／settled事实及generation `64bbd9b6-cab0-42c7-886c-888e0e9a2f6e`。独立peer仍当前；peer与Host正常console／Wait／EOF／原native Store首次关闭均已知。原结束后frozen copy计数显示Session／messages、Run／模型／索引／Apply及安装调度均为零，且只有一个原confirmed prepare，不借同key重放。

该结果仅签本仓native输入与原CLI技术控制消费；未请求Agent业务、自动普通重开、停用／不同core、所有多主体负控或物理卸载。R12／R13旧输入的有效业务／安全子范围仍按原输入复用，不冒充新工件的全业务验收，也不重跑无关006／T016。T015、T010和完整三域V不勾选；下一步沿原优先级补真实Workflow受阻／物理卸载及历史读取，保留Agent普通重开／替换和完整业务、D局部资格门。没有真实外发／费用、跨仓Workbench接收、旧unknown清理或指纹安全网绕过。

<a id="r15-original-package-lifecycle-persistence"></a>

## R15 原包安装／卸载意图持久化接缝（2026-11-08，源码已落，相关Go验证未运行）

回到原T004／T010时，先区分已准入历史和Host-owned物理资源：原schema7的`package-admit`、不可变包及admission没有安装／移除事实；原Workflow ZIP及image仅借用。主正常lease检查和恢复namespace不是同一契约，不能从恢复页的固定名称直接推断正常open限制；本次没有扩大任何安装目录namespace，也没有删除或转接借用源。

技术差集见[原设计5.3.1](<plan.md#531-原安装operation与物理包状态的后继接缝>)：新增[安装008脚本](<../../internal/storage/sqlite/migrations/installation_008.sql>)及[原链／冷验证](<../../internal/storage/sqlite/assembly_package_schema.go>)，仅全新安装schema8；原001–007、工作区schema7／format8及原fresh7入口不变，无7→8升级。新有限kind和phase仍在原安装operation，精确intent只是不可变关联，installed／removed只在原operation committed时追加；准入历史不充当物理presence或被删除。新[DAO](<../../internal/storage/sqlite/assembly_package_lifecycle.go>)按当前原安装operator、原key优先、精确包／base revision、accepted／unknown互斥及同事务确认保护；原[准入DAO](<../../internal/storage/sqlite/assembly_package.go>)在新8上共享该包意图栅栏，旧profile路径不改。原fresh安装历史校验明确识别新genesis，不添加升级pair；新增原[Store入口](<../../internal/installation/store.go>)不接公共API或自动迁移。

已写[存储组件](<../../internal/storage/sqlite/assembly_package_lifecycle_windows_test.go>)和[原生Store profile组件](<../../internal/installation/assembly_package_profile_windows_test.go>)，目标是原key／当前权、CAS、accepted／unknown与准入互斥、原COMMIT错误、不可变历史、完整冷验证和旧profile不变。测试中的可信DAO确认只是合成SQL刺激，不证明真实缓存、排空或删除；Store测试保留原owner，首次关闭不明不重试／清理。

首次原runner job `pwsh-f6b08bdfc95a4cfc`退出1，发生于Go启动前：`The process cannot access the file 'E:\Workspace\aboard\aboard-host\.data\cache\compat-build\prepare.lock' because it is being used by another process.` 未生成该次Go日志、运行测试或建立产品操作。定向元数据仍见其他Go进程95076／103000、启动于2026-11-08 01:44:55 +08:00；本会话不终止、删除锁、排队绕过或借普通Go替代固定runner。冻结前补核冷验证的pending base／kind奇偶／保留准入关联并gofmt后，第二次job `pwsh-32ebe6641c1e47d1`仍在同一Go前exclusive-open处退出1，未启动测试、未生成组件日志。当前源码及新增测试尚未得到编译／运行证明，必须在实际资源变化后用原runner核必要差集；不是新的权限或B／D全功能前置。

R14文档集中原输出后来实际完成：`run-4ilv69k_`结构56 docs／0 errors／0 warnings，checker-tests 246.321s与CI 42项／53.383s均退出0。原入口相对保留base仍选中了9项工具／CI dirty，确实重跑了合成，不沿用此前“只复用run-z3gderq9”的文字冒签本次执行；[原集中输出](<../../.data/logs/008-validation/agent-host-native-cli-docs-20261108.log>)保持原样。没有补签旧安全网指纹。

R15当时未闭门：没有owned缓存、实际安装／卸载消费、所有登记／组成／准备入口的包栅栏接线、跨页稳定集合、原生闭区／全部实体与实际尾调查或物理删除后历史验证；未改公共契约或Workbench，不签T004／T010或完整V。其后原runner差集及实际Agent普通重开见R16，不重标上述旧失败或以组件代物理资源。

<a id="r16-agent-ordinary-reopen-and-package-persistence"></a>

## R16 原Agent普通重开实际消费与原包持久化差集（2026-11-08）

按当前授权和2026-11-08继续实施反馈，装配仍只调用原平台／领域接缝，不另建executor、registry、生命周期manager或三域业务协议。本批实际产品终点是原Host退出后独立新Host普通Open消费已知Agent intent；包持久化验证是原Workflow物理闭环的必要子差集，不冒充卸载完成。

### 原包持久化：实际失败、最小修正与验证

- 共享Go进程实际退出后，首次调用误用了runner的位置参数，原PowerShell报`go.ps1: 找不到接受自变量 './internal/storage/sqlite' 的位置参数。`，未启动Go。改为原`-GoArgs`数组，不改runner、不额外探锁或排队。随后的[原输出](<../../.data/logs/008-validation/package-lifecycle-persistence-runner-recheck-20261108.log>)退出1：新脚本未进入原编译embed，报`open migrations/installation_008.sql: file does not exist`；旧schema7准入三组通过，不倒改为全通过。
- 仅在[原embed声明](<../../internal/storage/sqlite/migration.go>)追加新008，下一[原输出](<../../.data/logs/008-validation/package-lifecycle-persistence-embed-recheck-20261108.log>)仍因新8冷schema拒绝而退出1。定向定位到本次新SQL的中部注释紧贴CREATE TABLE，原精确DDL解析未将其识别为创建语句；仅将自己的注释移到脚本头，不改原parser／编译DDL／FK／ledger或001–007。
- [DDL修正后输出](<../../.data/logs/008-validation/package-lifecycle-persistence-ddl-recheck-20261108.log>)中sqlite全部九组通过，包6.929s：新六组原key／CAS／冷历史、unknown／拒绝／当前权、精确输入／准入互斥、原COMMIT错误、fresh8与旧profile保护、冷canonical／DDL负例，加原schema7准入三组。同次installation未编译：并发[Knowledge测试](<../../internal/installation/knowledge_long_run_integration_windows_test.go>)的`os`／`unsafe`／`golang.org/x/sys/windows`当时未使用，整条命令退出1；未代改该文件、删测试、换tag或把失败签过。
- 观察该实际编译输入已于2026-11-07 18:30:54 UTC改变后，只补未执行的[原native Store profile测试](<../../internal/installation/assembly_package_profile_windows_test.go>)，不重跑已通过SQL。job `pwsh-27c61b00d3134e6b`退出0，case 0.13s／包6.001s，[原输出](<../../.data/logs/008-validation/package-lifecycle-native-profile-current-20261108.log>)及[新根](<../../.data/logs/008-validation/package-lifecycle-installation-2495694235>)保留：原7与全新8、拒绝重建已存在目录、普通重开、原身份／首次关闭已知。没有新升级pair、工作区profile、公共API、缓存或物理删除。

### 实际独立新Host普通Open

- [薄适配](<../../internal/installation/assembly_agent_reopen_windows.go>)在原成功Open后核准确8/7、同一当前session execute、原组成intent／revision、旧epoch的Agent confirmed原事实、精确包／selection和原准入，然后只调用原`PrepareAssemblyAgent`。Agent witness先于原Workflow共享entity启动；不可用Agent不阻独立Workflow。没有恢复旧handle／authority、创建Session或重写业务执行。设计及未闭负控见[6.6](<plan.md#66-agent普通重开的原prepare薄适配>)。
- 复用R14当前完整工件`2308088959`及原Node 24.22.1／Pi 1.5.0／Cordis 3.18.1，未改生成JS、公共契约或部署文件；本次真实prepare继续逐字节核原完整source pins。新[Host／client产物](<../../.data/logs/001-validation/assembly-agent-reopen-current-20261108>)由原runner构建。首次[输出](<../../.data/logs/008-validation/agent-ordinary-reopen-current-20261108.log>)退出1仅因新增冻结观察器把`sql.NullString`直接转为`[]byte`；改为先核Valid再读String，产品产物未变、未启动该次实际场景。
- [原实际CLI消费者](<../../tests/acceptance/assembly_agent_cli_windows_test.go>)的必要延伸，job `pwsh-c220fbf21d734f72`退出0，case14.30s／包20.196s，[输出](<../../.data/logs/008-validation/agent-ordinary-reopen-observer-recheck-20261108.log>)及[新根](<../../.data/logs/001-validation/t023-1455432893>)保留。Host1真实原CLI准入／显式prepare／原key调查，generation `7d9dd934-bb08-428a-9772-c690cd59da7c`；peer结束、console／原Wait／EOF／native首次关闭后才启动独立Host2。Host2只普通Open，取得新epoch；未发送prepare或业务操作，原key三次GET保留原事实。其正常结束后的同一frozen-copy观察确认仅新增一个confirmed原prepare及精确包／selection、新generation `150b1669-b954-4f85-a0a9-76a70f3e53d5`；原历史完全不变，Session／messages／Run／model／index／Apply及安装调度计数仍全部零，两Host原尾均已知。

只复用R13原输入下已验单例业务、R14资格化／公开控制及原等待／unknown保护的适用范围；未把它们重标为本工件全业务矩阵。本次没有重跑T016／006、清理旧unknown、跨仓接收或补安全网指纹。T015完整多轮／工具、停用／真实不同core、普通重开全负控仍未齐；截至R16收尾，T004／T010的实际被消费owned字节、原包栅栏全入口／稳定登记、原生闭区和全部实际尾、物理移除后当前授权历史仍未实现，下一动作继续该原Workflow闭环，D只按T017当前局部输入推进。

<a id="r17-workflow-owned-install-and-consumer"></a>

## R17 Workflow原operation owned安装与实际业务消费（2026-11-08）

来源为原T004／T010及[现行连续授权](<../../.specify/memory/authorization.md#008-continuous-lifecycle-20261107>)，不是重新规划、平台重写或新增任务。R16已经证实的SQL／native profile和Agent独立普通重开按原输入保留；本次只补Workflow实际被消费的安装字节，不重跑Agent资格／业务或完整006／T016主链。设计落在[原5.3.2](<plan.md>)，没有第二registry、资源池、执行器或通用包管理器。

### 原owner与有限native适配

- [原安装操作适配](<../../internal/installation/assembly_workflow_install_windows.go>)先核当前installation.operator及原key，沿原DAO accepted intent／revision和原operation资源引用后才做真实字节效果。明确准入仍与安装、保存、prepare和Run分开；同key原调查不因当前状态变化重放。查询沿原当前权／actor关联，不开文件或runtime。
- 复用原product pin及[ZIP资格化](<../../internal/assembly/artifact.go>)，复制完整ZIP及已pin PE至安装私有根两个固定digest文件；不通用解包、不下载／装依赖、不改或删除借用源。[native适配](<../../internal/platform/windows/installation_package_windows.go>)仅复用原Lease的相对CREATE_NEW、非reparse和私有ACL，真实File先交原owner再做后续校验。复制使用32KiB有界缓冲、原生写入／flush和各输出／源第一次Close；部分输出、效果／首尾unknown保原operation、文件与容量依赖，不自动清理／回滚／重派。
- 安装8的原[装配选品](<../../internal/installation/assembly_workflow_windows.go>)观察同一state／pending后，仅把精确owned PE交原Runtime产品；后者照旧做完整SHA／PE／Go／Eino／ABI资格、probe、typed Run、Wait／EOF／Close及原单Cordis。旧7借用路径不变，不凭缓存存在或安装确认授callable／业务权；公开安装8／物理包API和恢复namespace不借本次native消费签过。

### 最小失败与当前修正

1. [首次实际命令](<../../.data/logs/008-validation/workflow-owned-install-actual-20261108.log>)退出1：本次代码错误引用仅含稳定身份的`Identity.SchemaVersion`。只改为复用原`ReadInstallationIdentity`完整校验读，不加Store缓存／DTO权源。修正后[下一输出](<../../.data/logs/008-validation/workflow-owned-install-identity-recheck-20261108.log>)在原CreateWorkspace报`installation budget unavailable for current verified state`，尚未安装。
2. 先准确接入原创建finite profile后，[输出](<../../.data/logs/008-validation/workflow-owned-install-profile-recheck-20261108.log>)仍报相同预算错误；继续追原SQL reserve，而非更改磁盘容量／等待。只允许fresh安装8沿原assembly workspace7／format8、原retention installation schema和原assignment。旧001–007、workspace schema、金额／配额算法与原key先查不变。
3. [下一输出](<../../.data/logs/008-validation/workflow-owned-install-budget-recheck-20261108.log>)已实际完成安装，但原prepare分配时报`unauthorized`／`current installation authorization denied`。[原Workflow ledger有限profile补8及负例输出](<../../.data/logs/008-validation/workflow-owned-install-authority-recheck-20261108.log>)中fresh／旧profile保护通过5.960s，同次真实prepare仍失败，整条命令退出1，不签绿。最终沿实际call path定位`workflowServiceAllocation`复用的[原assignment reader](<../../internal/storage/sqlite/agent_allocation.go>)仍只允4／5／7；只加准确安装8，当前workspace.execute、原assignment事务／容量及原Workflow authority完全不变，不新建共享资源池。有限profile测试继续拒绝未来版本。

以上失败及其原输出保留；未删负例、换旧字节／tag、重派unknown或借后绿补签旧失败。没有修改D源码、正式数据／秘密、全局配置、官方helper、locator或安全网指纹。

### 实际owned包消费者

[原实际消费者](<../../internal/installation/assembly_workflow_integration_windows_test.go>)新增`TestAssemblyWorkflowActualInstalledPackageConsumer`仅复用同一原helper的owned分支；旧借用分支不变。job `pwsh-66700b9b38014dd1`退出0，case3.99s／包9.813s，[完整原输出](<../../.data/logs/008-validation/workflow-owned-install-allocation-recheck-20261108.log>)保留。

- 同一原worker的image SHA为`aed153d0eff527f1d488bcc9ced0d7f068c779e762613fa1cee4f6e98bf20258`；native execution manifest digest仍为`38c6f5caa1d2892932720cd9db06ef2cc477b858e60ac2d504ef072fdeafa2b2`。本次fixture资格ZIP artifact为`e2586296b31963a1af805bd1eea9a8c1ee6dcc2b124820179a588850ce22428a`，不以它重标旧R6分发ZIP，更不把不同ZIP或新generation当不同core。
- fresh安装8、原Creator与workspace7／format8、原当前保护会话／权限及精确组成；先明确准入，再原key install／三次同key及by-operation调查。安装后状态仍未准备；明确prepare后，断言实际消费的image不等于借用源且位于原安装根。
- 沿原typed Eino Run及独立期望`旅行杯\n容量350毫升\n颜色蓝色`取得候选，确认不会自动Apply后才走原独立正式提交；随后停用截止新Run、原Run调查／历史、原Close／Wait、停用普通重开、明确再准备及已知intent普通重开新generation。实际原资源结束沿原helper核验；没有重写006业务端口／结果持久化，或用健康检查代实际Run。

截至R17收尾，已完成实际Workflow owned安装与原业务消费者这一产品子闭环，当时不是物理卸载完成。T004整项及T010／完整V仍不勾选；当时下一动作是包意图栅栏、稳定完整登记、原生闭区与物理删除／历史，后续实际增量见R18，不倒改当时结果。部分输出／首尾unknown完整native负控及其他原验收义务继续有效；绝不把借用源作为删除对象、或以共享entity.Wait作观察。Agent剩余完整业务／替换／负控与T017按D实际局部输入仍各守原任务，不等B／D整体发行或Workbench接收。

<a id="r18-workflow-owned-uninstall-and-history"></a>

## R18 Workflow原互锁、实际卸载与当前权历史（2026-11-08）

本批沿原T010／T019／T025和连续授权，产品终点为已经实际消费的owned字节解除引用后真实移除，并继续沿原对象权限读Run／正式结果。复用R17原worker／owned安装／typed Run／独立oracle／显式Apply，不新增executor、registry、资源池或通用包manager。设计只补[原5.3.3](<plan.md>)；未改spec、原任务编号或验收次数。

### 原owner与完整集合

- 新安装8的原卸载accepted／unknown冻结原登记增删改及新create／register／relink；原Begin卸载先拒绝未决绑定／另一卸载，冷校验拒绝重叠。不是把客户端可见页当完整登记，也不冻结授权撤回或借此续权。
- [原卸载薄适配](<../../internal/installation/assembly_workflow_uninstall_windows.go>)只复用当前installation.operator、原包operation／key／引用、全部登记keyset、原`Lifecycle.WithClosed`和[原目录冻结](<../../internal/installation/directory_registration.go>)。原登记／预算调用参数不变；安装调查直接核真实tenant／AllowedLocation／RootVolume／FileID，不伪造工作区principal、OpenOwner或epoch。所有闭区锁及native pins保持到调查、效果和首次关闭；目录unknown使原生命周期保留unknown。
- 在完整集合仍冻结时调查停用仍选中组成、旧修订／其他主体未决生命周期及原Run风险；两个固定owned文件先同时取得原DELETE pins并核完整ZIP及原PE摘要。活跃原消费者不能被取消或entity.Wait“观察”掉。第一次disposition之后的部分效果、首尾／当前权／提交unknown保留原操作、真实文件／目录owner和容量依赖，不假拒绝／回滚／自动清理。只有实际首次关闭和原事务确认后追加removed；准入及领域历史、借用源保持不动。

### 失败与必须复验的差集

1. [首次输出](<../../.data/logs/008-validation/workflow-owned-uninstall-actual-20261108.log>)退出1，仅新增代码误把原native File当作`os.File`／ReaderAt：`file.Stat undefined`及`missing method ReadAt`，实际场景未运行。不添加第二Close／文件owner；改用原`FrozenInputSize`及借用同一受持有handle的32KiB ReaderAt，复用原生定位／ReadFile／Validate，无dup／包装／隐式Close。
2. [修正后实际输出](<../../.data/logs/008-validation/workflow-owned-uninstall-handle-recheck-20261108.log>)退出0，case4.87s／包10.851s。随后补冷重叠拒绝及合成冻结差集时，调用命令误把installation专用worker flag传给sqlite；[该原输出](<../../.data/logs/008-validation/workflow-owned-uninstall-interlocks-current-20261108.log>)整条退出1，sqlite报`flag provided but not defined: -workflow-test-worker-image`，并未执行其测试。同条原installation当前源码实际卸载case5.24s／包15.437s及原native fresh7／8通过，不重标为整命令绿。
3. 只补未执行的[SQL／登记输出](<../../.data/logs/008-validation/workflow-owned-uninstall-sql-interlocks-20261108.log>)：其余原包／登记差集及九个未决绑定／冷重叠分支通过，新冻结fixture因INSERT未显式列名而在到达触发器前报`cannot store TEXT value in BLOB column directory_registration.root_file_id`，整包退出1。不改生产trigger／类型／断言；只按原登记列名构造可达INSERT，随后只重验该新family，[原输出](<../../.data/logs/008-validation/workflow-uninstall-registration-fixture-recheck-20261108.log>)退出0，case0.22s／包6.256s。accepted与unknown下205行（含pending）跨100／100／5页保持相同，页间增删改和新绑定均由原冻结拒绝，已知零效果拒绝才解除冻结。SQL是合成保护，不冒充实际native未知尾。

### 真实产品操作与保留范围

[同一个原消费者](<../../internal/installation/assembly_workflow_integration_windows_test.go>)的`TestAssemblyWorkflowActualOwnedUninstallAndHistory`复用R17 owned分支，当前源码的最后实际执行见上述15.437s原输出：

- fresh安装8／workspace7 format8，明确准入／owned安装／prepare；原活跃scope卸载以`scope_not_closed`拒绝，不取消原实体，随后原typed Run、独立期望`旅行杯\n容量350毫升\n颜色蓝色`及显式Apply仍成功。
- 原正常重开／停用／Close后，当前installation.operator的客户端roots刻意不包含真实登记工作区；完整调查仍因`composition_selected`拒绝，证明不借可见性过滤漏引用。明确保存空组成revision2并原Close／Wait后，原卸载`008f0000-0000-4000-8000-000000000056`确认`packageRemoved`，两个固定owned路径实际不存在；三次同key与by-operation保持原事实，不重执行。
- 原借用ZIP／PE仍在；随后普通有权打开并从原DAO读Run及正式Apply后对象，均与移除前事实相同，不依赖已移除的可执行文件。实际输入仍为image SHA `aed153d0eff527f1d488bcc9ced0d7f068c779e762613fa1cee4f6e98bf20258`／native manifest `38c6f5caa1d2892932720cd9db06ef2cc477b858e60ac2d504ef072fdeafa2b2`／本fixture ZIP `e2586296b31963a1af805bd1eea9a8c1ee6dcc2b124820179a588850ce22428a`，不是不同core替换。

这签一个native实际受阻→解除→物理删除→当前权历史子闭环，不签完整T010／V08。截至R18，真实inflight Run尾及未知原生尾／部分disposition／首Close故障矩阵、独立进程卸载／历史、公开预览确认／安装8 DTO和恢复namespace仍未闭；后续指定真实原尾与部分故障差集见R19，不覆盖其余未闭门。Agent／Knowledge、发行和Workbench不由此签过。原R7／R16及T016有效输入按实际差集复用，没有重跑完整006／Agent资格或清理unknown。

<a id="r19-workflow-actual-run-tail-and-partial-removal"></a>

## R19 真实在途Run、未知首尾与部分移除（2026-11-08）

本批继续原T010／T011／T019／T020／T025，复用R18同一个原业务消费者、当前owned安装、typed Eino Run、独立三行oracle和独立正式Apply；没有复制006业务循环、替换HostPort或增加registry／manager／资源池。输入仍为R18的image SHA `aed153d0eff527f1d488bcc9ced0d7f068c779e762613fa1cee4f6e98bf20258`、native manifest `38c6f5caa1d2892932720cd9db06ef2cc477b858e60ac2d504ef072fdeafa2b2`和fixture ZIP `e2586296b31963a1af805bd1eea9a8c1ee6dcc2b124820179a588850ce22428a`；不是不同core或重签T016。没有改原生产30秒或公开协议。

### 同一原Run与资源尾

- [实际原尾消费者](<../../internal/installation/assembly_workflow_run_tail_windows_test.go>)沿原[业务模板](<../../internal/installation/assembly_workflow_integration_windows_test.go>)。原每Store私有观察在原BeforeRead成功后只延迟同一个已分派的NodePort调用，随后仍经原CallNode当前权／cutoff；原Invocation、lease、Run ID、资源引用、native worker／管道及Wait／EOF／首Close没有替身。观察不提供结果、权限或新的执行入口。
- [首条原输出](<../../.data/logs/008-validation/workflow-actual-run-tail-uninstall-20261108.log>)整条退出1，但其中真实在途case通过5.33s：Run `3ce49a53-d790-46b6-addd-881c856274b5`原Read持有时，卸载60以原scope未闭拒绝，不Stop／cancel；三次同key仍为同一Run／generation／唯一lifetime，未ended／released。解除原Read后，同一消费者完成独立期望、显式Apply、解除引用、真实移除56和当前权Run／正式结果历史。后续delta为默认nil、无结果／权限作用的私有disposition观察及新增负控fixture；nil分支原效果和首次关闭路径不变，新增有观察分支由本轮部分移除case实际复验。该已证成功闭环按此差集复用，不机械从头重跑。
- 同条未知尾case已经到达真实首Close故障，但新fixture错误预期较晚的scope拒绝，原输出为`installation authorization persistence unknown; dependent authorization fenced`。这是更早的原依赖授权栅栏，不是放宽权限的理由。只把新负控改成要求ErrAuthorizationUnknown、零新Run／零卸载操作；没有修改权源或unknown规则。原失败root／Run保留，不清理或补签结束。

### 故障与最小差集

1. 仅未知case的[原复验](<../../.data/logs/008-validation/workflow-unknown-tail-authority-recheck-20261108.log>)退出1于[共享候选测试](<../../internal/installation/knowledge_candidate_product_windows_test.go>)的`bytes`／`encoding/json`／`internal/protocol`三个unused imports，实际场景未运行；不改D文件、删测试或绕runner。该精确输入从3,703字节／UTC19:47:03实际变为16,451字节／UTC19:49:20后才重新编译，不把旧错误或D整体发行当当前全局前置。
2. 新部分移除case复用同一在途／Run／Apply／解除引用模板。仅新增私有disposition后观察，以本case刚取得的两个owned DELETE handle作故障刺激：ZIP已真实disposition并关闭消失，未disposition的PE仍在；原owner随后Validate／第一次Close失败。该刺激不触碰借用源或此前unknown，不提供cleanup／回滚。首次[当前负控输出](<../../.data/logs/008-validation/workflow-native-unknown-partial-current-20261108.log>)退出1于新增observer误用字段`err`；原输出类型实际字段是`end`。只修新fixture字段，不改原File／Close或断言。
3. [最后实际输出](<../../.data/logs/008-validation/workflow-native-unknown-owner-recheck-20261108.log>)退出0，包13.109s；未知Run case2.52s、部分移除case4.61s。没有重跑整个006／Agent资格、没有更换worker或增加等待／容量。

### 当前实际结果及未闭范围

- 未知Run root `workflow-assembly-native-2456899623`、原Run `07ac3779-e1e5-46e4-bffa-c63e8ff91c85`：原stdin首Close故障后，原native Wait错误、PhysicalEnded为false、原process root／image pin／lifetime仍持有。三次原key及卸载61被原依赖授权栅栏拒绝；卸载未生成新操作，不取消或释放原引用，也不把该授权拒绝伪称成已调查的卸载记录。两个owned文件保留。
- 部分移除root `workflow-assembly-native-3045205360`先以真实Run `96cde5d7-fdb1-4e44-a234-1aa6286d39b2`再次经过原在途拒绝和业务消费；原卸载 `008f0000-0000-4000-8000-000000000062`出现ZIP实际已删／PE仍在、原首次Close未知。原accepted事实、installed revision1／pending、同一owner及容量／安装依赖保持；三次原key与by-operation不变，新key63在效果前拒绝，disposition观察仅一次。不追加removed、不自动补删PE、不关闭／重派该unknown。
- 上述故障根在施加故障前已挂到原静态保留图，跳过仅针对本case故障根的普通cleanup；没有操作任何已有用户unknown，后续OS退出也不补签原实体／资源已知归还。原通过、原失败和未验分轴保留。

这关闭指定真实在途→原尾解除→物理移除／历史及两个未知故障窗口，不签完整T010／V08。其余首尾／提交／丢确认矩阵、跨进程卸载与移除后历史、公开安装／卸载预览确认与安装8 DTO、恢复namespace，以及Agent剩余业务／替换和D实际局部资格仍按原任务推进；不要求B／D整体发行或Workbench放行。

<a id="r20-workflow-package-public-product-and-cold-history"></a>

## R20 包生命周期公开产品与独立Host包历史（2026-11-08）

本批沿T004／T010／T013／T014／T023把原native服务接到有限预览／确认／调查及实际aboard-client，到此收口，不追加Workflow故障组合。原T016／006后端、R19真实Run／Apply／原生unknown与部分移除事实按有效差集复用，不改签、不重跑。原安装DAO／operation／容量、单Cordis和闭区原语不另造owner或循环。新增共享生成JS已改变Agent实际部署输入，后续T015须用当前字节新资格化，不重标R16旧包，也不等待005整体发行。

### 原产品适配

唯一OpenAPI增加三个有限包生命周期操作及严格DTO，原生成器生成五个消费者。预览只观察原state／base，摘要绑定原安装、当前主体、kind及精确包等完整字段，明确引用在确认时核，不宣称可安全移除。确认和查询转到同一原native方法，保原key先调查、当前权／late-auth、CAS、实际文件和未知owner。accepted／unknown保守投影unknown，committed／rejected保原settled事实；包历史不等于当前字节、callable或业务权。

原Host仅init明确fresh8 profile，旧默认2／Knowledge6／assembly7不变，serve／open不迁移。三个flat CLI命令走原protected client、固定生成路由、一POST和完整原结果。新增[共享32条literal raw／SHA](<../../tests/fixtures/assembly_workflow_package_vectors.json>)由Go与[Node](<../../tests/fixtures/verify_assembly_workflow_package.mjs>)消费相同字节，覆盖四种outcome、重复／未知／null／尾随、规范63-bit及矛盾phase／observation；正控只签结构，不冒充native摘要资格或授权。

### 失败、事实和最小修正

1. [首条输出](<../../.data/logs/008-validation/workflow-package-public-native-20261108.log>)退出1：固定operation保护实际95而非93。单源已有007授权的两个派生操作，只补两个明确ID并固定34＋24＋12＋7＋18，保生成漂移／revision原保护，不以动态len放行；后续native未运行。
2. [下一输出](<../../.data/logs/008-validation/workflow-package-public-native-count-recheck-20261108.log>)保护和旧7实际HTTP通过，新8在安装前失败。新fixture误套旧7借用产品的package_not_admitted／unprepared；fresh8未owned安装的原产品先返回unavailable／dependency_unavailable。仅改准确profile观察，保安装后仍unprepared、execute拒绝及无操作／无内容就绪，不改生产状态规则。
3. [共享字节后的原输出](<../../.data/logs/008-validation/workflow-package-public-wire-cli-native-recheck-20261108.log>)Node32/32通过，Go在测试前被原prepare.lock拒绝。没有删锁、排队、手动probe或沿用旧共享编译错误。独立工作后观察Go进程已结束，仍由原runner取锁执行未运行差集。
4. [首个native产品输出](<../../.data/logs/001-validation/workflow-package-native-20261108/build-and-actual.log>)两产品构建成功，但case0.64s在原/v1/context失败，尚无包操作；该Host未知根保留，不强停或补签。原[支持集](<../../internal/installation/auth.go>)仅列7，fresh8返回ErrSchema。只让准确7／8承接同一原集合，不改权限、其他profile或future拒绝；补真实7／8 context正控，仅重建受影响Host，复用源码未变的已构建客户端。

### 实际结果与当前边界

| 原检查／消费者 | 原结果及适用范围 |
| --- | --- |
| 唯一生成／Host genesis／有限HTTP／纯预览摘要 | 原生成与check退出0；Host6.820s／assembly0.194s／HTTP11.544s，见[组件输出](<../../.data/logs/008-validation/workflow-package-public-components-20261108.log>)；组件不代native |
| 共享字节与CLI六组 | Node32/32；Go共享字节5.786s、六组CLI10.975s通过，含原key／63-bit／一POST／完整关联／诚实outcome，见[原输出](<../../.data/logs/008-validation/workflow-package-public-available-recheck-20261108.log>)；原Revision语法及旧负例未弱化 |
| 真实7／8 HTTP | 最后[原context与产品输出](<../../.data/logs/001-validation/workflow-package-native-context-20261108/context-and-actual.log>)退出0，包9.324s，旧7 case1.19s／新8 case2.22s；protected operator、明示准入／安装、owned准备／状态／停用、disabled仍选中拒卸载、明示解绑／原Close后物理移除、原拒绝key不重派及原历史不变。业务Run／Apply未请求，复用R19业务证据 |
| 两原生Host与实际CLI | [原消费者](<../../tests/acceptance/assembly_workflow_package_cli_windows_test.go>)同条最后输出通过case6.07s／包6.291s。实际init明确fresh8，Host1准入／预览仍无文件、确认产生两owned文件、三次原key与调查不变、明示移除后两文件消失。原Host正常console／Wait／EOF／native结束后，独立Host2用当前同主体新session读取并三次重复两原操作，文件始终不重建；新预览为removed／revision2。两peer／Host首尾已知，新根`t023-2674842972`；无workspace open／prepare／Run／模型／索引／Apply请求 |

输入仍是原固定image SHA `aed153d0eff527f1d488bcc9ced0d7f068c779e762613fa1cee4f6e98bf20258`、native摘要 `38c6f5caa1d2892932720cd9db06ef2cc477b858e60ac2d504ef072fdeafa2b2`与本fixture ZIP `d456ca741c31df99073bb0488d31033f1aae3204023c1fa061e24cadbe013993`，不与R17–R19另一ZIP混同。源仍借用、许可仍合成fixture，不签发行者／完整许可或不同core。文档原子替换EIO后读取确认原文未变、原文件独占读取可用才重试；不是产品复验或权限绕过。

本批有限公开产品与跨Host**包原操作**读取已兑现。完整V08的跨Host原Run／正式正文历史、完整两主体／容量与其余原门、恢复namespace、Agent完整多轮／三工具与真实替换、D局部资格、发行／Workbench接收仍未闭；不签T010、T015或三域整体。近期确有无效泛化源码查询与重复CLI读取，已停止；必要全域文档检查不取消。下一动作优先T015完整消费，不新建效率报告或再次审计。

<a id="r21-agent-three-turn-original-consumer"></a>
## R21：Agent实际装配的固定Session三轮原工具与独立Apply（2026-11-08）

本批只关闭原T015的实际Pi接入消费承诺，不再追加Workflow故障组合，也不接管005第二真实Runtime或提前签T009／T012、完整V07／V08。仅扩展[原公开业务消费者](<../../internal/transport/http/assembly_agent_business_windows_test.go>)并增加[三轮模型观察及消费断言](<../../internal/transport/http/assembly_agent_three_turn_windows_test.go>)；生产协议、原Session／Run、Host模型／工具实现及单Cordis均未改。

### 当前输入与实际结果

原生成JS已变，旧2308088959工件不再冒充当前输入。通过原资格测试生成的新根为`.data/logs/008-validation/agent-fixed-input-2890764152`：Node24.22.1／Pi1.5.0／Cordis3.18.1，90个npm location、10,902个文件、83份许可文件，展开163,625,564字节、完整inventory 2,098,337字节／ZIP中央目录1,406,015字节。ZIP为`85f99a1989af5c35f733b8059ef70d93d12ebe920b55c629c8248e5124c6dff7`，inventory为`25d1ee93942e2c905f19c0101ef6d744f7c361b6eac74c1697fe5b113d5243c5`，catalog为`7306fb1bb90d379a3f720412f4ef45a42b2c5bcc45f40768e7a63cd37995c41d`。这仍是原授权本地合成许可fixture，不签官方发行者、完整许可交付或发行。

| 原检查／消费者 | 原结果与范围 |
| --- | --- |
| 当前完整资格 | 原`tools/go.ps1 -GoArgs`运行`TestAssemblyAgentActualLocalPackageQualification`通过，case8.96s／包9.154s；[原输出](<../../.data/logs/008-validation/agent-t015-current-qualification-20261108.log>)，job `pwsh-c74759756cad4ea8`退出0。原准入／按key调查／完整字节及已知首尾，不执行模型业务 |
| 旧查询消费与新三轮首验 | [同次原输出](<../../.data/logs/008-validation/agent-t015-three-turn-actual-20261108.log>)整命令退出1：旧单Run查询case8.22s通过；新三轮在完成工具及Apply后的原Run比较处失败case8.14s。旧单Run不因后续观察器修正重跑；失败及原根不回填结束 |
| 新三轮原关联复验 | 同一原runner仅运行`TestAssemblyHTTPAgentActualThreeTurnToolsAndExplicitApply`，保`-count=1 -v -timeout=180s`及上述完整包目录／固定Node／精确ZIP三个原flags；[原输出](<../../.data/logs/008-validation/agent-t015-three-turn-original-association-recheck-20261108.log>)退出0，case9.74s／包15.775s，job `pwsh-97c517beb6dc4475`。根`assembly-http-2632371090`，prepared generation `652402c0-150b-4d38-952e-60541ac03b5e` |

实际消费者沿原protected HTTP、当前权、DPAPI provider、本地TLS模型端口及真实Node／Pi／完整source pins准备，固定一个Session及prepared generation发三次明确Run；6次真实Host模型端口交互依次消费`read_resource_version`、`propose_resource_change`、`query_business_state`。模型peer仅使用合成响应，严格校验实际请求、前轮已确认消息和原工具结果，不替代Runtime、工具或数据库。正式消息cursor为0→4→8→12，三个Run各2个模型步骤／1个工具，精确资源／Agent／Session／原代及消息关联不变；前轮候选也必须进入下一轮实际模型上下文。

每轮工具后正式资源仍为v1。用户经原公开preview独立审阅后，用**原工具候选**的id／digest明确Apply至v2，不把独立审阅新候选冒充原候选；v1历史保持。旧Run／Session／Apply key与调查不产生额外模型IO；stale cursor和原key异义均409，模型计数不增。原compound Close／WaitClose完成、模型active为0之后才结束peer；不是用logical succeeded或内存消失代实际尾。

### 失败分类、复用与剩余门

首验失败来自新增观察器将整个RunView比较，误含每请求的correlation。原[Run投影](<../../internal/transport/http/agent_run.go#L16-L32>)明确接收当前请求corr；只在比较副本排除此字段，其他全部原Run字段仍逐一整体相等，生产代码与业务输入未改。首验未到该场景后续调查／compound Close，缺少完整新场景结束证据，因此只补该场景的原关联复验，未重跑已过旧查询消费或T016／006。通过后仅修正共享末尾日志的1或3 Runs／2或6模型／1或3工具文字，不据此再跑已验业务。

复用R13原事务精确代准入／SQL及旧producer保护、R14原产品控制、R16独立Host普通打开的原范围；本次新JS包已重新资格化并完成原业务，不重标旧输入，也不把R16旧包的普通重开当本新包完整冷开／拒绝矩阵。T015按自身接入门完成；T009／T012／T021–T025的真实不同core、完整重开负控、跨Host原Run／正文及两主体／容量、D实际两实现资格、发行／Workbench接收仍按原任务未闭。R19部分物理移除后的原operation、installed revision1／pending、owner及容量未动，不重复Close、旧key重派、新key绕行或清理unknown。下一动作沿T009／T021核当前真实不同Agent实现的局部可交付输入；缺件只阻对应替换，不回头无限细化Workflow。

<a id="r22-agent-eino-original-assembly-consumer"></a>
## R22：复用同一008消费者接入原真实Eino（2026-11-08）

首个待区分事实是“原第二真实SDK尚不存在”还是“原Eino已可用但008未消费”。定向核[原005任务](<../005-m5-minimal-run/tasks.md>)、[固定依赖](<../../go.mod#L3-L7>)和[原Eino适配](<../../internal/installation/agent_eino_windows.go#L128-L335>)后确认后者：Eino v0.9.22直接构造ADK Agent／Runner，原`Runner.Run`迭代至真实EOF并join原回调；模型／工具仍走原Host端口，不是Pi重打包或只替换Runtime标签。不把005整体发行或其未闭门设为008局部接入前置，也未重跑005主链。

### 本次差集与实际结果

仅将[同一008业务消费者](<../../internal/transport/http/assembly_agent_business_windows_test.go>)的固定Pi选择提为显式参数，增加`TestAssemblyHTTPAgentActualEinoThreeTurnToolsAndExplicitApply`，原Pi入口仍传原精确选择；[原三轮观察器](<../../internal/transport/http/assembly_agent_three_turn_windows_test.go>)只将末尾结果文字按实际选择输出。未复制Session／Run／工具循环，未改生产代码、协议、原Cordis或SDK。ZIP／inventory及完整source pins沿R21当前2890764152输入复用；Eino SDK由原固定Go runner编入Host，不声称它位于该JS ZIP内，也不沿用Pi组成的解析结果代Eino精确选择。

同一原`tools/go.ps1 -GoArgs`仅运行新增Eino场景，保`-count=1 -v -timeout=180s`和R21三个精确包目录／Node／ZIP flags。[原输出](<../../.data/logs/008-validation/agent-eino-assembly-three-turn-actual-20261108.log>)退出0，job `pwsh-2b44d9894af74039`，case13.66s／HTTP包19.577s。根`assembly-http-782766482`，prepared generation `97f2f468-4ed1-4812-900c-c5451ba50cc7`，实际Session／三个Run均绑定`eino/0.9.22/aboard-agent-runtime/1`及同一原prepared代。

原protected HTTP／DPAPI provider、精确包准入与显式prepare之后，固定Session完成三次明确Run、6次实际Host模型端口交互、`read_resource_version`→`propose_resource_change`→`query_business_state`及cursor0→4→8→12。观察器检验前轮已确认消息与原候选进入下一轮请求；每轮工具后正式资源仍v1，独立用户审阅后Apply**原工具候选**至v2，原v1不变。stale cursor／原key异义409、原Run／Session／Apply key及调查均无额外模型IO；原compound Close／WaitClose、模型active0和peer首尾已知。模型peer是本地合成TLS响应，不冒充付费外部推理或真实用户数据。

### 复用资格与未闭门

本次只有上述两个Go测试源差集；JS分发、完整包字节及原Pi选择不变，R21 Pi三轮、R13原SQL代准入、原Eino SDK回调／取消／失败阻后续的既有证据各守原输入范围，不为参数提取重跑主链或重新资格化同一ZIP。没有新生产行为或设计接口，因此不另建plan／任务、第二registry／资源池／执行器。T015／T016原状态保留，其他任务不借此勾选。

T009／T021的**同open、provider无关原slot CAS和旧代截止／实际排空仍未闭**。当前[原registry](<../../runtimes/agent-js/registry.mjs>)的legacy Agent scope含Runtime身份，[原native publication](<../../internal/installation/agent_runtime_control_windows.go>)也按同一admission owner校验；这保护005既有Pi／Eino共存，不能全局删provider键或把两个独立准备当成一次共享slot换代。后续只沿原kernel／native admission及精确业务绑定补该必要差集，不冻结尚未落地的详细接口；T012完整重开、T017当前D两真实实现、完整V07／V08、跨Host原Run／正文和两主体／容量、正式许可发行／Workbench接收仍保留。R19原部分移除／unknown的operation、installed revision1／pending、owner及容量未动，不重复Close、重派或清理。

<a id="r23-agent-original-assembly-slot-and-consumers"></a>

## R23：Agent原slot扩展及当前双SDK消费（2026-11-08，T006／T009／T021子范围）

### 问题、最小方案与原责任

R22证明两个真实SDK各自可消费，不证明同open共享slot换代。原005按Runtime分区的Pi／Eino并存是有效语义，不能全局删其scope字段。沿[原设计4.1](<plan.md#41-已有实现与必要扩展>)在同一原通道加入有限`agent-assembly.v1`：四scope＋固定能力／primary slot决定替换范围；provider、完整package三字段、runtime三字段和generation仍逐项精确绑定。唯一[机器契约](<../../contracts/openapi.json>)增加三项严格私有控制schema并生成原五个消费者；不增加HTTP operation、业务Run协议、registry、SDK、权限中心或资源池。

[原registry](<../../runtimes/agent-js/registry.mjs>)继续使用Cordis children／隔离service与原opaque handle；[原bridge](<../../runtimes/agent-js/control.mjs>)仍从唯一原entry反查完整binding并`readPublished`，不能拿metadata当current。[原单pump](<../../internal/installation/agent_runtime_wire_windows.go>)保1MiB控制／4MiB Run、全局sequence／pending／原reply关联及坏流关闭；[native有限端口](<../../internal/installation/assembly_agent_control_windows.go>)沿同一原admission begin／confirm，旧代新准入在原publish IO前截止，ack精确确认后才签新代。截止后unknown保原pending／引用，不回滚复活；已知stage拒绝不擅自截止旧代。legacy Pi／Eino scope与各自current保持原语义。

[原entity publication](<../../internal/installation/agent_runtime_entity_windows.go>)仅扩展已accepted主体／operation的资源关联：ready引用先于SDK取得，真实compiled Eino仍走原ADK；同动作取同原引用，异义拒绝、退休引用不重发。原列表／原控制实体持有全部旧新SDK及原尾，不另建current表。[原准备producer](<../../internal/installation/assembly_agent_runtime_windows.go>)在既有正式动作、当前权、revision／intent、完整包与source witness核验之后才提供该关联；原Session／Run及同事务新写准入不另建执行循环。新generation在原admission保精确selection，legacy getter保持原值。

### 分层验证与当前固定输入

| 实际检查 | 原结果与边界 |
| --- | --- |
| 原Node六文件差集 | [原输出](<../../.data/logs/008-validation/agent-assembly-slot-node-20261108.log>)，job `pwsh-80fec8bccd094b66`退出0，110/110，1624.9912ms；新assembly、legacy registry／control、Workflow、Knowledge、run-wire。含provider／package／版本原CAS、三项gate／stage失败、错expected／scope、混合短读短写与唯一原association。仅原组件范围，不代007索引业务或物理排空 |
| native控制／原桥接受影响差集 | [原输出](<../../.data/logs/008-validation/agent-assembly-slot-native-20261108.log>)，job `pwsh-697a5a6f88fc4446`退出0，installation16.226s。实际Node／Cordis同primary Pi→Eino CAS、旧gate截止且原引用保留、同一进程legacy双current仍合法；严格scope／完整binding／1MiB及原wire／admission／Workflow差集通过。错ack保pending用原合成控制producer，不冒充正式动作或物理unknown |
| 原entity producer接线后差集 | [原输出](<../../.data/logs/008-validation/agent-assembly-slot-entity-and-qualification-20261108.log>)，job `pwsh-eb2266d907b64b4e`退出0，8.496s。真实原entity先保ready再构造两SDK、同动作零新sequence、异义拒绝、Pi→Eino同owner CAS、旧原引用不重发；原不同scope与Workflow先后顺序也通过。此命令漏资格测试显式Node opt-in，资格项实际SKIP，不计其通过，后续仅补该资格 |
| 当前完整工件资格 | [原输出](<../../.data/logs/008-validation/agent-assembly-slot-current-qualification-20261108.log>)，job `pwsh-c781e256a8314c23`退出0，case10.64s／包10.798s；原安装准入、完整字节／source pins、满ordinary原key零重放与原首关闭。第一次原runner在PREGO遇真实prepare.lock占用，未生成资格操作／工件；没有删锁、kill或绕runner。独立观察已无Go编译进程后由同一原入口取得后续实际结果 |
| 新控制路径上的两真实SDK业务 | [原输出](<../../.data/logs/008-validation/agent-assembly-slot-both-consumers-20261108.log>)，job `pwsh-ab1eb53dca794d5d`退出0，Pi13.03s／Eino12.46s／HTTP31.711s。两者均由原正式prepare进入新assembly控制路径，再沿同一原业务消费者各自完成三轮／三工具／独立原候选Apply和原compound Close |

当前新目录`agent-fixed-input-955294178`重新资格化了变化后的JS／生成输入，不重标R21／R22旧2890764152。固定Node24.22.1、Pi1.5.0、Cordis3.18.1，Eino0.9.22仍由原Go1.27.2编入Host。90个npm location、10,902个完整文件、83个实际许可文件、expanded163634054、inventory2098337、central1406015、descriptor500、catalog1332；原8MiB inventory／central、256KiB公开manifest及其他边界未放宽。raw ZIP `3dc582adf8fa5fa3f4c5a34e3a6ee7c7bac0fceb5e89627bc39601210169644b`、完整inventory `877892e1511762b64f51f79ef921691aa9ca99d4523e5a98b16920d6b65988f0`、semantic catalog `b5665534dbd84f60d4acb8baa06864fa9133787c9693343ed2424d39fd6915c5`分别核验。仍为合成受控本地包，不代publisher／完整许可或正式发行。

Pi根`assembly-http-1951783958`／generation `e90e1848-789c-4401-b4c2-21bc957d424c`，Eino根`assembly-http-2623040342`／generation `f9bae49b-2624-48f1-9123-c9ddd8742cc2`。每个消费者均沿实际protected HTTP／DPAPI／当前execute／原SDK与Host端口：一个固定Session、三次明确Run、6次本地TLS模型交互、三项原工具及cursor0→4→8→12；每轮工具不改正式v1，独立用户审阅后Apply原工具候选至v2，v1不可变。原key／调查零新增模型IO、stale／异义409、原compound Close／WaitClose及peer结束已知。本地模型响应是合成fixture，不代付费外部推理或真实用户数据。

### 复用、差集和未闭门

本次delta是有限schema／五生成消费者、原JS kernel／bridge／entry、native原admission／pump／publication及008原prepare接线；故原JS六文件、受影响native控制与原entity、新完整工件和两个SDK消费者都补实际差集。原005／006业务协议、SDK循环、SQL／迁移及source tail实现未改；既有原SDK取消／失败阻后续、R19实际物理unknown／部分移除及T016证据只按原范围复用，不重跑主链，也不把组件known-end签成这些故障门。唯一生成漂移检查通过；不进行原安全网已拒的全仓末次指纹或补签。

本批原slot kernel和原producer的子范围不签T006／T009／T021整项：尚未把两个受信精确release在同一正式组成revision变更中消费并闭合旧业务在途／迟到、30秒publish pending／unknown和全部实际排空矩阵。独立Pi／Eino三轮通过仍不能代此；T012全负控／独立重开、T017当前D两真实实现、完整V07／V08、跨Host原Run／正文及两主体／容量、正式许可发行／Workbench接收继续保留。下一动作沿原T009／T021补正式release／组成的原同slot换代消费，不再从缺SDK或全B／D未发行起步，不扩展Workflow故障组合。R19原unknown／部分移除的operation、installed revision1／pending、owner及容量未动，不重复Close／重派／清理。

<a id="r24-agent-formal-provider-replacement"></a>

## R24 原Agent正式组成provider换代与原业务消费（2026-11-08）

### 最小原接缝与取证范围

R23已证明原slot和两个SDK，实际缺口是受信配置只有一个selection，不能把另一组成provider消费成真实原publication。本次只在原[包配置](<../../internal/installation/assembly_agent_package_windows.go>)和[Host输入](<../../internal/host/config_windows.go>)添加显式、至多一个不同固定SDK的`alternatives`；省略仍为原单选。两描述指向同一精确完整包／primary slot，仍是同一原catalog、source pins、owner、entity及控制泵，没有第二release registry、资源池、安装器或业务循环。Eino仍是真实原Host Go SDK，不是Pi重命名或第二份分发包。

[原prepare选择](<../../internal/installation/assembly_agent_runtime_windows.go>)、[原结果投影](<../../internal/installation/assembly_agent_prepare_windows.go>)及[普通重开](<../../internal/installation/assembly_agent_reopen_windows.go>)都取正式组成的精确显式选择；原[业务publication观察](<../../internal/installation/assembly_agent_business_windows.go>)同时核confirmed generation，避免Pi→Eino→Pi时误取第一个旧Pi引用。原accepted／key-first／当前权／revision／intent／包准入／source witness与原SQL准入不变。配置推荐不是安装、prepare、业务权或Apply；metadata解析仍守原generated语法，固定SDK资格由原Store freeze拒绝，不在配置层伪造新的授权／能力中心。

### 本批实际结果及原失败

| 范围 | 结果与证据 |
| --- | --- |
| 原runner首次进入 | job `pwsh-225dc25e0c9b414e`退出1，PREGO `prepare.lock`被其他进程占用，未进入Go或产品动作。保留原失败；没有删锁、kill、手工探测lease或绕runner。观察资源变化后仍由原入口自行取得后续结果 |
| 当前组件全量选择 | [原输出](<../../.data/logs/008-validation/agent-formal-provider-replacement-current-20261108.log>)，job `pwsh-fc476bb87d4a4856`退出1。其余原Agent包／精确绑定／source tail与Host原配置／完整metadata／pre-ingress族通过；新增观察器两处失败，未启动后续实际消费者：一处把原FreezeCatalog规范化结果与caller结构直接DeepEqual；另一处把合法generated runtimeId `other`误判为配置语法错误 |
| 仅修观察器的最小复验 | [原输出](<../../.data/logs/008-validation/agent-formal-provider-observer-recheck-20261108.log>)，job `pwsh-e0c8d72c663b4c87`退出0；installation 8.717s／Host 8.737s。比较原单选规范化的全部artifact／inventory，另保非法runtime语法负例和合法metadata不等于SDK准入的正例；原native非固定SDK拒绝已在前次选择通过。没有改产品语法／预算／权限求绿，不重跑前次已过族 |
| 正式组成换代与原业务消费 | 同一原输出，`TestAssemblyHTTPAgentActualSameOpenProviderReplacement` case11.22s／HTTP17.137s退出0。[原共同消费者](<../../internal/transport/http/assembly_agent_business_windows_test.go>)及[换代驱动](<../../internal/transport/http/assembly_agent_replacement_windows_test.go>)只调用原公开预览／保存／prepare／Session／Run／查询；没有注入runtime、授权、状态或替代业务循环 |

实际fresh安装7／工作区8/7根`assembly-http-3112144946`，同一openEpoch内正式组成revision1／Pi generation `ebab837a-a637-4a11-b058-99dfcffd9cc2` → revision2／Eino `9d084e72-5865-4a19-aba1-05ed12ec6f46` → revision3／Pi `11c06997-f21b-4ac9-b92e-b46501896881`。每次换代是显式原组成CAS和新prepare动作；原动作三次重复／调查保持原事实、零模型IO。Eino沿同一真实Host端口和原SQL完成固定Session三次Run／6次本地合成TLS模型交互／三项原工具／cursor0→4→8→12；独立用户审阅后Apply原工具候选，v1保留、v2明确写入。返回Pi后新Session成功但不发Run，旧Pi Session未改写，退役Eino的原Run key／调查仍为原selection／generation／已知结束且不重派，全部原compound Close／WaitClose及peer结束已知。

### 输入复用及未闭门

本次仅上述Go原接缝／测试／设计差集；JS、生成契约、SDK循环、原SQLite与source tail实现未变，故复用R23当前完整`agent-fixed-input-955294178`及其三摘要／全部资格边界，不重做包或重标旧工件；实际原admit再次核完整ZIP与部署source pins。R23 Node110/110、原native控制／legacy并存及既有SDK取消／首失败证据只按未变范围复用，未重跑005／006主链或T016。模型响应仍是本地合成fixture，不代付费外部推理、真实用户数据、publisher／完整许可或正式发行。

本批是同包两真实SDK的正式provider换代消费子范围，不是不同包／版本的完整replacement矩阵。旧Pi准备后没有在途业务，返回Pi只建新Session；不外推旧代忙碌／迟到、30秒publish pending／unknown、各故障窗实际尾或独立新Host换代恢复。T006／T009／T021、全部V与T017当前D两真实实现仍保原门；T015／T016已完成不重签，T012全负控、跨Host原Run／正文历史、两主体／容量、发行与Workbench接收不借此通过。R19原unknown／部分移除的原operation、revision1／pending、owner与容量保持不动。下一动作只补原换代在途／迟到与原等待／实际尾必要差集，按实际D输入承接T017，不新增审计阶段、不等全B／D发行或扩展Workflow故障组合。

<a id="r25-agent-original-model-inflight-replacement"></a>

## R25 原Agent模型在途换代、晚响应截止与原本地尾（2026-11-08）

### 实际闭环与边界

本批只在[原共同消费者](<../../internal/transport/http/assembly_agent_business_windows_test.go>)中参数化一个实际本地TLS peer屏障，由[在途消费者](<../../internal/transport/http/assembly_agent_inflight_windows_test.go>)驱动原公开端口。没有改产品、SDK、权限、契约、SQL或资源owner，也没有替代Runtime、业务循环、结果注入或手工结算。屏障只延迟原模型HTTP响应，不代Host的实际尾；失败不defer解除／Close来制造已知。

同一openEpoch中先显式准备Pi并创建原Session／Run，确认其真实模型请求已进入peer且未返回；再由原组成CAS／prepare换成Eino，保持原Pi请求仍在途。旧Run三次原key保持原代且零重派，向退役Pi Session发新key由原入口拒绝501、对应调查404，没有新业务事实。Eino在另一固定Session沿同一原SDK／Host工具／SQL完成三次Run、6次本地合成模型交互、三项工具、cursor0→4→8→12和独立用户Apply原候选，旧HTTP尾仍未结束。

随后才解除原Pi peer，返回合法的`query_business_state`工具请求。原Host拒绝晚响应写E及后续F：旧Session只有原user一条、cursor1，旧Run无结果、ToolCallCount0、不冒称成功；Eino计数仍6，旧peer调用恰1。全批共两个Session／四个显式Run／七次本地模型HTTP交互，不把独立旧请求藏入新代计数。原Host本地结束经独立当前`workspace.run.read`调查已知，最后仍必须执行原compound Close／WaitClose，再首次结束peer，才签本批结合尾。

### 原失败、契约核对与最小复验

| 范围 | 实际结果 |
| --- | --- |
| 首次实际消费者 | [原失败输出](<../../.data/logs/008-validation/agent-original-inflight-replacement-actual-20261108.log>)，job `pwsh-3693c531d363463f`退出1，case11.59s／HTTP17.522s。新代三工具、旧响应无E/F及原本地尾观察已到，之后断言`ended original key restarted/rebound the retired Run`失败；根`assembly-http-4246458604`不复用、不补签compound Close |
| 首失败原因 | [原StartAgentRun投影](<../../internal/installation/agent_run_public_windows.go#L27-L33>)只持execute、读原workspace事实；[原本地尾join](<../../internal/installation/agent_run_projection_windows.go#L16-L19>)只授独立run.read。workspace active=1可以继续保留未决E/F，而原安装reservation已经实际本地结束。因此execute原key回执physical=unknown，与当前run.read的physical=ended不应整对象等同；不是从回执借用兄弟权限的理由 |
| 观察器修正 | 先分别断言POST仍unknown、GET确为ended，再仅在比较副本对齐physical字段；CorrelationId仍按原每请求语义归零，其余全部字段严格比较。模型计数、原gen／输入／事实／历史及实际尾断言均保留；不改产品或以放宽授权求绿 |
| 原runner资源争用 | 修正后的首次进入在Go前因原`prepare.lock`占用退出1，未产生新产品操作；保留失败，不删锁、kill、手工探测lease或绕入口。单次进程观察不代资源归还，最终由同一原runner自行取得后续结果 |
| 当前完整复验 | [原输出](<../../.data/logs/008-validation/agent-original-inflight-projection-current-20261108.log>)，job `pwsh-8b06fd9b39a34909`退出0，`TestAssemblyHTTPAgentActualReplacementWithOriginalModelInFlight` case10.90s／HTTP16.773s；原compound Close／WaitClose及peer结束均已到 |

当前fresh安装7／工作区8/7根`assembly-http-1825008636`；原Pi Run `45723959-79d7-4ef3-b19e-106d74e23427`／generation `9af5abb0-d90c-4ec0-ae63-2363a6756842`，正式换代后Eino generation `32541467-513e-4185-a809-4cea625a7aa1`。旧Run结束后原key及调查各三次保持原事实、零模型／工具重放。原本地reservation结束不改签未决workspace业务、remote／usage／effect或配额结算轴，也不凭逻辑终态／SDK返回代物理尾。

### 复用与剩余门

本批仅测试／观察器差集，继续复用R23当前完整`agent-fixed-input-955294178`及R24原配置／正式换代接缝；原admit实际再核完整ZIP与部署source pins。JS／生成契约、两个SDK业务循环、原SQL、source pins和实际尾实现未改；R23／R24原组件及已验消费者只按未变范围复用，不重做包、005／006／T016或独立空闲换代。模型响应全部本地合成，不代付费外部模型、真实用户数据、发行或完整许可。

R25仅关闭指定的实际旧模型在途／晚响应及结合本地尾子范围；不同包／版本、全部stage／publish ack故障窗、30秒pending／unknown及原owner／容量完整矩阵仍保T006／T009／T021原门。T015／T016不重签，其他任务与完整V不勾选。R19原unknown及部分移除的operation／revision1 pending／owner／容量保持原样；T017按当前D实际资格承接，不等全B／D发行、不另起审计或扩展Workflow故障组合。

<a id="r26-agent-original-publish-reply-caller-boundary"></a>

## R26 原Agent实际发布ack与调用者30秒边界（2026-11-08）

### 原接缝与可证伪范围

[原pump](<../../internal/installation/agent_runtime_wire_windows.go>)仅在实际读取并完整校验`runtimePublished`的scope／sequence／replyTo后，经原entity已有Store到[原观察器](<../../internal/installation/assembly_wait_windows.go>)延迟交付同一waiter。等待不持wire锁，恢复时再核同一pending和原失败栅栏。观察器不能返回替代ack／结果／授权／结束，也没有第二registry、资源池、操作或业务循环。

[新消费者](<../../internal/installation/assembly_agent_publish_wait_windows_test.go>)只参数化[原native准备fixture](<../../internal/installation/assembly_agent_prepare_windows_test.go>)，独立固定R23当前`agent-fixed-input-955294178`的ZIP／inventory摘要，不改旧fixture的历史固定输入。fresh安装7／工作区8/7先明确准备Pi，再保存同epoch的revision2／Eino。此后原Node／Cordis真实发布ack已被原reader读到，但尚未交付原waiter；不能冒称字节未到、worker仍执行SDK或完整丢ack。

原timer收到的限制严格仍为`30*time.Second`。未触发受控deadline时调用者未返回；触发后只返回同一accepted／pending原事实，runtime为空，原旧代截止／新代pending、同一原waiter／entity／source pin和额外一个action容量持续持有。原ordinary保留循环下三次POST原key及调查完全不变，timer和发布观察各恰一次，没有重新stage／发布或提前释放。只有显式解除该实际reader后，才允许原正式操作确认精确Eino generation，并只释放原action容量；共享process仍存在，最后仍由原compound Close／WaitClose证明结合尾。失败不defer解除屏障制造已知。

### 实际结果与复用

[原输出](<../../.data/logs/008-validation/agent-native-publish-wait-actual-20261108.log>)，job `pwsh-07bd58252b944ef9`退出0：`TestAssemblyAgentActualPublishReplyCallerBoundary` case7.54s，installation包22.003s；同命令原Agent控制／wire、有限Assembly控制与entity、Workflow原控制差集均通过。未匹配的Knowledge测试不冒称已运行。

实际根`agent-preparation-native-878660768`；初始Pi generation `f85123f3-a070-43c6-94e2-2efcecc5e501`，原新动作`008a0000-0000-4000-8000-000000000008`最终确认Eino generation `41d3da41-966e-4dc0-91b0-21c0d005e2fc`。原compound Close已知；没有请求Session／Run、模型、索引或Apply，不把未发业务当完整零副作用负控矩阵。

本次delta为原native ack交付的私有观察点与原fixture参数化；JS／生成契约、SDK业务循环、SQL、已资格化完整分发包及source尾不变。原准入实际再核完整ZIP／source pins；复用R23包资格、R24正式换代和R25在途业务仅限未变范围，不重新打包／重标旧资格，不重跑005／006／T016。受控30秒停止等待与同一原生尾已证，**不代墙钟30秒、完全丢ack／失败首尾、冷unknown、不同包版本或全部容量矩阵**。T006／T009／T021完整门继续未闭；T015／T016及原编号／承诺不动，R19未知／部分移除原owner和容量不清理。

<a id="r27-agent-late-publish-first-close-unknown"></a>

## R27 原发布晚ack与首次关闭unknown（2026-11-08）

### 同一原资源图与实际结果

只扩展[R26消费者](<../../internal/installation/assembly_agent_publish_wait_windows_test.go>)及[原native准备fixture](<../../internal/installation/assembly_agent_prepare_windows_test.go>)，不新增生产钩子、registry、操作、资源池或业务循环。仍在原reader已完整校验实际发布ack但尚未交付同一waiter时，触发严格原`30*time.Second`受控调用者边界；原accepted／pending、原action容量、旧代截止与新代pending均保持。这里不是ack字节丢失，也不是墙钟30秒资格。

仅在本次新fixture的原stdin实际句柄上施加成熟首Close故障，再由原`stopInput`取得并缓存真实`os.ErrClosed`。实际原OS Wait结束时，发布waiter和action仍被同一owner持有；随后显式交付该真实晚ack，原生产发布的截止后检查拒绝确认，原动作成为unknown／observation unknown，runtime为空。第一次原entity Wait继续观察SDK、原OS、两路EOF及首pipe尾；尽管OS／EOF均已观察，失败首Close仍使原结束不确定。原process root、entity、source pin、原操作、旧代截止／新代pending及额外一个action容量全部保留，不因晚ack或OS退出变为known。三次同key及调查保持同一unknown、timer／reply各一次；新key被原`ErrOpenUncertain`栅栏拒绝，无重派或新容量。

[原输出](<../../.data/logs/008-validation/agent-native-publish-firstclose-unknown-actual-20261108.log>) job `pwsh-8b92e5548a2040d9`退出0，installation包19.592s：原known分支`TestAssemblyAgentActualPublishReplyCallerBoundary`7.93s，compound Close已知；新`TestAssemblyAgentActualLatePublishReplyRetainsFirstCloseUnknown`5.60s。新unknown根`agent-preparation-native-726429326`，待发布generation `7816f752-a379-443b-9e8b-cf16cc27d239`，原action仍为`008a0000-0000-4000-8000-000000000008`。fixture只在全部保留断言通过后标识预期unknown并停止cleanup；没有再次Wait／Close、强停、释放、重建或补签该根，也未触及R19等旧unknown。

没有请求Session／Run、模型、索引或Apply，不能据此签完整零副作用负控。差集仅两个测试文件；生产控制／SDK／JS／生成契约／SQL／source生命周期未变，R23当前`agent-fixed-input-955294178`完整资格及R24／R25仅按未变范围复用，原准入仍实际重核完整ZIP和source pins。未重标工件或重跑005／006／T016。本次只补一个实际晚ack＋失败首Close窗，不代完全丢ack、其他未知首尾／提交窗、冷unknown、不同包版本、墙钟30秒或完整容量矩阵；T006／T009／T021整项仍未勾选。

### T017局部输入复核，不设全D前置

本轮只读协查当前[007任务原owner](<../007-knowledge-first-slice/tasks.md>)和实际实现，未执行其Go／Python／Node或改D文件。当前[产品Selection](<../../internal/installation/knowledge_runtime_config_windows.go>)只接受USearch2.19.3；[真实worker](<../../runtimes/knowledge/worker.py>)实现USearch build／query，FAISS1.12.0仍仅[组件适配声明](<../../runtimes/agent-js/knowledge-adapter.mjs>)，不代第二真实算法或ABI资格。007原T032–T036及其局部门仍归D，不迁入008或要求全部D完成。

[原固定产品loader](<../../internal/installation/knowledge_runtime_product_windows.go>)可复用完整本地闭包／许可字节／PE ABI核验，但内层`aboard.knowledge.package/1`身份不等于008发行ZIP artifactDigest／安装事实／发行许可交付。[准备脚本](<../../tools/prepare_knowledge.py>)的`prepare(lock, install=False)`是静态本地校核；`check`／`probe`实际创建ORT会话并推理、建USearch索引／检索及解析合成PDF，不能借来签零模型／索引／解析的装配prepare。原`publishKnowledge(..., qualified)`的true必须承接真实资格与完整原尾，不能由元数据自报。

T017实际局部缺件为两真实实现的受控完整发行输入、明确且实证无业务的技术prepare、基于原manifest／当前权的纯只读coverage观察。现有[来源列表／派生原事实](<../../internal/installation/knowledge_index_windows.go>)及[Resolve／ReadDerive](<../../internal/installation/knowledge_service_windows.go>)可复用；完整[Query](<../../internal/installation/knowledge_query_windows.go>)会恢复发布并执行embedding，不能当无业务状态getter。以上是局部适配输入，既不借metadata签T017，也不把B／D全盘发行或007候选模型旧质量结果设为其他无冲突工作的全局前置。

<a id="r28-workflow-removed-independent-run-body-history"></a>

## R28：物理卸载后独立新Host读取原Workflow Run与正式正文

沿[原native包历史fixture](<../../tests/acceptance/assembly_workflow_package_cli_windows_test.go>)增加可选业务历史分支，原包操作测试保持原路径；新[实际消费者](<../../tests/acceptance/assembly_workflow_business_history_windows_test.go>)复用原六节点Workflow定义、原typed Eino、受保护native端口／CLI、原登记和原关闭／只读闭库观察器，不另写业务循环、registry、权限或资源owner。以本批新构建的Host／client和原固定worker／sidecar执行，未重跑006或T016主链。

首轮[原输出](<../../.data/logs/008-validation/workflow-removed-cold-business-actual-20261108.log>) job `pwsh-abcf8da8cf684603`退出1，case7.28s／acceptance13.213s，停在`resource-apply`的`CLIENT_REQUEST_UNCONFIRMED`；合成根`t023-3160942713`仍保留，未重派其Apply／Run或补签Host结束。源级定位表明[原CLI回执检查](<../../cmd/aboard-client/resource_apply_windows.go>)故意只接受`m2-resources`，[原负例](<../../cmd/aboard-client/resource_apply_windows_test.go>)明确拒绝`m5-agent`；而[原DAO](<../../internal/storage/sqlite/resource_commit.go>)在schema4／7发出`m5-agent`回执。这是新fixture选错现有消费者的范围，不据此扩大CLI或删负例；首次Apply结局仍不回填为known。只将新场景中独立用户Apply改为现有受保护native `record-commits`，完整绑定原Run候选及原digest／manifest，未改生产、权限或候选语义。

修正后仅重验该未完成场景，[原输出](<../../.data/logs/008-validation/workflow-removed-cold-business-native-apply-recheck-20261108.log>) job `pwsh-277159a40c9041ea`退出0，case12.57s／acceptance18.519s；新根`t023-3062704893`。真实owned包安装及显式prepare后，原Run与独立三行oracle通过，正式目标在用户独立Apply前保持原版本；随后显式Apply原候选、disable、明确空组成（disabled仍选中不算解除引用），原close达到committed／drained，才沿原卸载操作实际移除owned ZIP与PE。借用输入不删，原包key／调查不重派。

原Host已知Wait／EOF／native结束后，独立新Host以新身份／epoch普通打开；同一当前主体三次读取原Run／原initiation／结果及正式正文，并重复原Start key，完整原绑定／结果／已提交正文不变。原只读闭库观察的业务／allocation计数及正式树在冷读取前后不变，两个owned文件持续不存在，无新Run／候选／Apply或文件重建；冷Host及peer首尾亦已知。这是单主体Workflow原业务历史，不是R20仅包操作历史，也不冒签完整两主体、Agent／Knowledge或全部V08。

差集仅两个测试文件；本批已构建产品因Go-test-only改动复用，原worker、ZIP／native执行摘要区分、生产SQL／原生命周期／权限不变。R18／R19仅按未变范围复用，旧unknown及部分移除owner／容量不触及。原共同过程141已明确用受控时钟与真实entity屏障；R26／R27在其已验范围有效，不另设墙钟30秒测试为前置。当前仅修正任务摘要中自行加出的该缺件，未删任何原30秒、负控、次数或实际排空义务；T010／T022／T025及完整V仍未勾选。

<a id="r29-workflow-removed-current-history-rights"></a>

## R29：物理卸载后原历史的第二主体与当前撤权

在[原owned卸载消费者](<../../internal/installation/assembly_workflow_integration_windows_test.go>)已完成物理移除、普通历史打开及原主体读取之后，仅对原正常分支接入[当前权差集](<../../internal/installation/assembly_workflow_history_rights_windows_test.go>)；在途／unknown／部分移除分支不变。不另造业务循环、执行路由、权限、registry或资源owner。实际Windows owner经原受保护管道控制面签发另一个合成数据库业务主体；这不是另一个Windows用户，也不伪造Authorization。

首轮[原输出](<../../.data/logs/008-validation/workflow-removed-current-history-rights-20261108.log>) job `pwsh-6e8897afb16e4f02`退出1，case4.60s／installation10.527s，停在`protected pipe failure at client-header-read`／`server-issue`，尚未签第二主体读取。新测试错误地用[原ServeSession](<../../internal/installation/auth.go#L342-L350>)申请`client.identity`；[原DAO](<../../internal/storage/sqlite/installation_auth.go#L115-L179>)明确区分普通授权会话与`CreateClientSession`身份用途，前者不能借action字符串请求后者。该失败是fixture调用假设，不是需要放宽的产品权限；原拒绝及失败保留，不重试或清理旧根。

只修新fixture为原工作区授权会话：原typed operator先创建无grant的第二主体，原实际管道拒绝其历史／operator授权会话且无token；随后明确授本区`workspace.run.read`及`workspace.read`，用既有`authIssue`实际握手签发原授权会话。不调用私有issuer、手造token或直接写SQL；不为本差集扩建客户端身份／TLS链。新的拒绝观察器只调用原ServeSession／ReceiveSession，要求原ErrUnauthorized、无token及该管道第一次Close已知，不用超时或断管本身代权限拒绝。

修正后仅重验该未完成的原native场景，[原输出](<../../.data/logs/008-validation/workflow-removed-current-history-grant-recheck-20261108.log>) job `pwsh-cad2e36231734e89`退出0，case4.66s／installation10.580s。真实typed Eino Run／独立Apply、明确解除组成、原Close与两owned字节实际移除仍沿同一原消费者。第二主体的当前read-only权限能读取原Run、结果及正式正文，完整原绑定／结果不变，不能获得execute；按Run ID的显式工作区读取不冒充原动作所有权，按另一主体的原initiation调查须返回原`sqlite.ErrKeyReuse`且全零view。

随后由原typed operator实际移除第二主体全部grant；保留撤权前的原Authorization句柄，再读原Run／结果／正文均为原ErrUnauthorized及全零返回，旧bearer不能恢复当前读权。新的实际管道授权请求也被拒绝、无token且首Close已知；不是用新身份会话或兄弟权限替代原撤权。原主体的原initiation历史及正式事实仍完全相同；原entity指针集合不增不换，两个已卸载owned文件持续不存在。没有重新激活旧包或派发业务来读取历史。

差集仅两个Go测试文件及本功能证据／当前摘要；生产权限、原SQL、SDK、worker、JS／资格化输入不变。R28独立OS Host的原Run／正文冷历史按未变产品与输入复用，本批不重跑该主链或005／006／T016。该样本证明原native授权与读取适配层的一工作区／两数据库主体当前权，不签完整公开HTTP／CLI两区两主体、客户端身份用途链、结果已读后交付前撤权屏障或全部V06／V08。26项任务、8项V、27项FR及11项SC的原承诺保留，仍仅T015／T016勾选；旧unknown、部分移除owner及容量不清理、不重派。

<a id="r30-agent-original-disable-and-explicit-reprepare"></a>

## R30：原Agent有限停用与新的显式准备

沿T010／T013／T014的原未完成范围补实际缺少的Agent停用产品端口，不扩展Workflow故障组合。已有Agent原动作kind与schema7账本已支持disable；新增[薄native适配](<../../internal/installation/assembly_agent_disable_windows.go>)仅使用同一OpenOwner、当前`workspace.write`、原key优先、同revision accepted／Finish、原动作ref与30秒等待、原entity publication／ready及同一`cutoffAssemblyAgent`。旧／其他域发布不受影响；unknown保同一原owner／pending／容量。停用不Stop、Wait、关闭source pins、清理SDK或改变组成／intent，逻辑确认不等于物理排空、业务settlement或卸载；没有新registry、池、生命周期账本或业务循环。

唯一[OpenAPI](<../../contracts/openapi.json>)增加`disableAssemblyAgent`，沿[原HTTP](<../../internal/transport/http/assembly.go>)独立可选有限接口与[原CLI](<../../cmd/aboard-client/assembly_windows.go>)的`assembly-agent-disable`消费，原prepare-only实现不被迫假造新能力。POST严格核kind／当前主体／原key／revision，GET仍可观察原历史kind；一次POST不自动重试，pending／unknown／failed保留原事实。新增[CLI差集](<../../cmd/aboard-client/assembly_agent_disable_windows_test.go>)保留裸命令／坏输入／矛盾结果负例。初次[组件输出](<../../.data/logs/008-validation/agent-disable-components-and-qualification-20261108.log>)因新增HTTP测试误写package `httpapi`而编译失败，仅修为原`httptransport`；后续[CLI输出](<../../.data/logs/008-validation/agent-disable-cli-and-qualification-recheck-20261108.log>)揭出既有结果schema允许disable携带runtime。没有删除该负例；在唯一schema增加disable一律禁止runtime的条件，仍保必填failure及confirmed prepare必有runtime，沿原生成器更新五个消费者，固定operation保护由95／18装配准确增为96／19并显式核新identity。

修正后[严格契约／CLI／资格输出](<../../.data/logs/008-validation/agent-disable-strict-contract-and-qualification-20261108.log>) job `pwsh-cd418b6f532441c8`退出0：原18条Agent字节／固定96 operation保护protocol5.826s，六组新增CLI与原Agent差集7.268s，实际完整工件资格case9.02s／installation14.880s。未影响的原Assembly／Workflow CLI结果按前一失败命令中已通过的范围复用，不把整条失败命令改签绿色。公开生成JS变化后重新资格化，未将旧955294178重新标当前。

当前合成工件为`.data/logs/008-validation/agent-fixed-input-2148638768`：Node24.22.1／Pi1.5.0／Cordis3.18.1，90 npm锁位置／10,902文件／83个实际license文件，展开163,634,920字节，完整inventory2,098,337字节、ZIP中央目录1,406,015字节、公开artifact500／catalog1,332字节。raw ZIP SHA为`5b45a579406dbda77c1fd28a15a415984bd5a3e95c6fdfb3839b7a033cf513c3`、inventory为`11d04ae64623f0f18650ad0e7195b16e773d6146f06e74ac1b70f737b55ce9fd`、catalog为`934daf48c61680cdf96fdb40a23f76cc46adebdf399623aa4e7f5391dc1b4ba6`。原完整CRC／source pins、当前准入、满普通槽原key复用与首次关闭均沿原资格化；synthetic LicenseRef不等于正式publisher、完整发行许可或可发布产品。

[原实际消费者](<../../internal/transport/http/assembly_agent_disable_windows_test.go>)仍复用[同一业务fixture](<../../internal/transport/http/assembly_agent_business_windows_test.go>)：真实Pi／原Host模型与工具／protected HTTP／原SQL，先完成原query Run的2次本地合成TLS模型与1工具，再显式停用。首轮[实际输出](<../../.data/logs/008-validation/agent-disable-original-http-actual-20261108.log>) job `pwsh-fae8580774cd47ac`退出1，case7.62s／HTTP13.522s，停在`original Session initiation did not preserve its settled history`，根`.data/logs/008-validation/assembly-http-3948598784`不复用、不补签首尾。[原Session投影](<../../internal/transport/http/agent_history_views.go#L14-L50>)的CorrelationId属于每次HTTP请求，不是持久关联；只修新观察器在副本中归零该字段，其余全部字段继续严格比较，不改SUT、权限、输入或既有历史规则。此前同命令有限HTTP路由组件已过，不重跑无关主链。

仅重验未完成实际样本，[原输出](<../../.data/logs/008-validation/agent-disable-original-session-history-recheck-20261108.log>) job `pwsh-fc29d6da98354d7d`退出0，case8.38s／HTTP14.298s，根`.data/logs/008-validation/assembly-http-2482781771`。原停用操作`008d0000-0000-4000-8000-000000000010`confirmed／settled且runtime缺省，三次原key／by-operation完全相同、异revision409；正式组成及intent不变。旧prepare及Session／消息历史不变，旧generation `86fe09d3-7713-4af7-aa10-7c131d19a6f4`不因查询恢复准入。新Session／Run501、无新Session事实／消息／模型请求；只有新的显式prepare `008d0000-0000-4000-8000-000000000013`发布`7979309e-3e1f-4677-8ab8-cd31194cdf10`，其新Session cursor0且模型仍无新增。停用时不声称SDK已结束；最后仍由原compound Close／WaitClose及模型活动归零后结束peer，原首尾已知。

另[JS首轮](<../../.data/logs/008-validation/agent-disable-js-contract-20261108.log>)的临时有限样本误删schema本来必填的failure，被严格验证正确拒绝（`invalid public protocol value`）；只修该内存fixture为`failure:""`。[重验输出](<../../.data/logs/008-validation/agent-disable-js-required-failure-recheck-20261108.log>)退出0，原18条精确raw／SHA Agent语料加6条有限disable／prepare形状在原validateJSON与decodeJSON均过，原生成漂移检查通过。未改官方helper、新建永久验证脚本或为观察器问题重跑已验业务。

本批仅签指定逻辑停用及显式重新准备的真实HTTP闭环；CLI本轮为组件，不签新增原生CLI进程、在途停用／全部unknown与首尾／满额、不同包版本、普通重开停用负控、Agent owned安装移除或完整两区两主体。R25–R29及005／006／T016在未改产品输入的原独有范围按实际差集复用，不借本轮撤销旧失败、unknown及部分移除owner／容量。26T／8V／27FR／11SC不变，仍仅T015／T016勾选；T017两真实发行、无业务prepare及纯coverage仅局部缺件，不是全B／D门。

<a id="r31-agent-disabled-independent-native-cli-reopen"></a>

## R31：原生CLI停用与独立Host普通重开负控

本批只补T010／T012／T014及V05／V06的指定产品差集：已停用但组成／intent仍保留时，原Host实际结束后的新Host普通open不能自动准备；新的显式prepare仍可产生新代。复用[同一原生CLI消费者](<../../tests/acceptance/assembly_agent_cli_windows_test.go>)，原启用场景仅包成默认false分支，新增停用分支共享原fixture／protected peer／真实Host与client子进程、原console退出及Wait／EOF／native首次关闭、已闭源的只读副本观察。不增第二业务循环、Runtime、registry、资源池、产品接口、schema或权限来源；生产代码、SDK、JS及原业务语义均未改。

测试的旧固定输入2308088959不再代表当前生成消费者。改为[R30已实际完整资格化](<research.md#r30-agent-original-disable-and-explicit-reprepare>)的`agent-fixed-input-2148638768`及其精确ZIP／inventory摘要，未重新标旧包，未因Go-test-only变化重复完整打包；原生产准入仍逐字节重核ZIP／完整CRC／已部署source pins。经原固定runner新建当前产品`.data/logs/001-validation/agent-disable-cli-current-20261108/aboard-host.exe`与`aboard-client.exe`，未覆盖旧image／未知根；当前Node／包版本、完整预算、合成LicenseRef及正式发行未验范围仍同R30。

[实际输出](<../../.data/logs/008-validation/agent-disable-native-cli-reopen-20261108.log>) job `pwsh-c6530c9051e94844`退出0，acceptance34.883s。原启用正控`TestAssemblyAgentIndependentNativeCLI`为14.31s，根`.data/logs/001-validation/t023-3030455569`；Host1明确准备`643f64f4-6c98-4e17-83a9-b3ee1fab962d`，原Host结束后Host2只普通open，原准备历史不变，新增精确prepare事实及新generation `604f31c8-ecdf-4098-9de4-cdd44c4bf5f7`。此正控用当前工件／当前产品补核被共享fixture参数化及输入更新影响的原分支，不重签旧R16当时字节。

新增`TestAssemblyAgentDisabledIndependentNativeCLIReopen`为14.65s，根`.data/logs/001-validation/t023-1425745731`：Host1原生CLI明确prepare `36d72015-d330-4c2c-9b59-b513fcd6ad20`后，经实际`assembly-agent-disable`得到confirmed／settled且无runtime；三次原key／查询完全相同，组成与激活intent未改。Host1已知结束后Host2独立普通open／新epoch，三次旧prepare查询及旧disable查询／POST（携新瞬态epoch）仍返回原完整事实和旧epoch；随后仅一个新显式prepare得到`7fbaaa68-1f51-4578-bf76-f28cd4b29cbd`。在Host2已知结束后，原生命周期完整集合严格等于两条不变旧记录加该显式key的唯一新记录，排除普通open或历史调查隐式准备；原记录runtime与公开新generation一致。停用时未把逻辑确认当物理结束，两个Host仍分别经原退出链证明首尾。

两分支各自在父setup结束、Host1结束与Host2结束后核原闭库副本：全部既有业务／模型／索引／Apply／allocation计数保持零，另核Agent Session及消息为零。没有派发Session／Run、真实模型、业务外发或Apply，也未新授业务权。当前仅所有者主体／单工作区；不代缺包／不兼容／撤权／容量／unknown等其余重开负控、在途停用／全部真实尾、Agent owned包移除、Knowledge、完整两区两主体／Workbench或发行验收。R25–R30及Workflow／005／006／T016仅复用未变产品、输入及独有分支，不重新运行旧主链或处理保留unknown。原26T／8V／27FR／11SC与task承诺不变，仍仅T015／T016完成。

<a id="r32-agent-unconfigured-package-independent-reopen"></a>

## R32：未配置Agent发行时独立Host普通重开与原历史

本批只补T012／T022、V05中未配置受信Agent发行的负控，非物理删除、损坏或不兼容包。沿[原生双Host消费者](<../../tests/acceptance/assembly_agent_cli_windows_test.go>)新增`TestAssemblyAgentUnavailablePackageIndependentNativeCLIReopen`，两条R31旧入口只转入默认`unavailable=false`的相同函数，原启用／停用分支的参数、动作与断言不变。Host1完成同一明确准入／准备及原key调查并经原peer／Host首次结束；此后仅在本轮独占合成配置中省略`agentAssembly`，保持原安装、Node、product home、根目录及权限不变，再启动独立Host2。没有改活源、删除借用工件、伪造未安装事实或新增产品fallback。

[实际输出](<../../.data/logs/008-validation/agent-missing-package-native-cli-reopen-20261108.log>) job `pwsh-552e146d353e42b7`退出0，case12.06s／acceptance18.020s，根`.data/logs/001-validation/t023-1286024518`，原明确准备generation为`05a59151-7b58-4f80-bc0f-e74185693c85`。Host2普通open成功并取得新epoch；当前catalog确无该精确artifact，但读取的组成／激活intent和旧准入事实均与原值完全一致。三次准备历史读，以及携新epoch的三次旧prepare POST，仍返回原完整确认事实／旧epoch／generation，不把旧确认投影成当前可用性。Host2经原退出链已知结束后，闭库副本的完整原生命周期集合严格仍等于Host1唯一的准备记录；普通open与历史调查没有创建新准备或重试。全部原业务／模型／索引／Apply／allocation计数及Agent Session／消息为零，两Host与peer首次结束均已知。

本轮仅改原Go测试与本研究／任务摘要，未改生产代码、SDK、JS、schema、权限或技术设计。复用[R31](<research.md#r31-agent-disabled-independent-native-cli-reopen>)新建且本轮生产输入未变的[Host](<../../.data/logs/001-validation/agent-disable-cli-current-20261108/aboard-host.exe>)／[client](<../../.data/logs/001-validation/agent-disable-cli-current-20261108/aboard-client.exe>)，由原固定runner执行新增场景；继续使用R30完整资格化的2148638768精确ZIP／inventory，原准入逐字节重核不减。共享函数对旧两模式默认false的动作／控制流保持等价，复用其刚通过的原独有正控／停用证据，不再重跑无变化业务链或打包。此次不签当前Agent四状态完整公开投影、新key缺包失败、损坏／摘要错／不兼容、撤权／满额／unknown等余下重开负控、不同版本、其他域或两区两主体。26T／8V／27FR／11SC与原任务承诺不变，仍仅T015／T016完成；T017缺件不阻其余范围，旧unknown与部分移除持有未处理。

<a id="r33-agent-current-state-finite-read"></a>

## R33：Agent当前状态有限读取接线与原生续验

首批时点仅完成以下源码／JS接线，Go／原生当时未执行；后续实际结果单列于本节末，不抹原失败。该批接续T013／T014，不把历史confirmed动作当作当前prepared／callable。唯一[OpenAPI](<../../contracts/openapi.json>)新增`getAssemblyAgentState`与严格状态／原因枚举，沿原生成器更新五个消费者；原固定保护源码增加显式新ID并改为97个operation／20个装配操作，但该Go保护本轮尚未运行。[原Native状态读取](<../../internal/installation/assembly_agent_state_windows.go>)只使用原OpenOwner、组成、全局最新本域事实和已有精确publication／source witness，核外层原记录与内层generation一致；prepared与同一原session的独立execute观察分离，内容固定not_observed。没有新current表／registry、权限来源、resource pool、SDK或业务循环，不调用factory／Prepare／模型／工具／Wait。未知和原DAO／授权错误不由状态读取洗成成功；晚核权失败返回零DTO。有限HTTP可选接缝及原client的`assembly-agent-status`只接收config／workspace与空体GET，200是观察成功，不是准备或执行成功。技术边界回填[原设计6.4](<plan.md#64-agent原动作的有限公开消费>)。

[CLI组件源码](<../../cmd/aboard-client/assembly_agent_state_windows_test.go>)保留五组严格grammar／生成路由／workspace关联／schema及非callable观察测试；[HTTP组件源码](<../../internal/transport/http/assembly_agent_state_windows_test.go>)覆盖有限read route、禁止GET body／隐藏prepare输入、正确workspace结果关联。旧未批准命令负例只改为非法`assembly-agent-status=now`，不删负例。拟用[原双Host消费者](<../../tests/acceptance/assembly_agent_cli_windows_test.go>)与[新增观察入口](<../../tests/acceptance/assembly_agent_state_cli_windows_test.go>)在未准入、已准入未准备、实际准备、停用、独立Host停用重开及新显式准备后各三次读取状态，并核原完整动作集合与零业务。源码已写，不代表这些Go组件、Host编译或原生闭环已经通过。

两次原固定runner在进入Go前均因`The process cannot access the file 'E:\Workspace\aboard\aboard-host\.data\cache\compat-build\prepare.lock' because it is being used by another process.`退出1，见[首条输出](<../../.data/logs/008-validation/agent-state-components-and-qualification-20261108.log>)及[第二条输出](<../../.data/logs/008-validation/agent-state-components-qualification-recheck-20261108.log>)。未取得原lease，后续Go／CLI／HTTP测试及完整新包资格化均未开始，也没有新产品操作或原生验证根。未探测、删除、杀进程或绕过原锁；只读进程元数据不当作lease已返回证明。本批不据此宣告产品失败或整项goal blocked，不要求B／D全量发行。

可独立执行的JS契约验证已通过：[输出](<../../.data/logs/008-validation/agent-state-js-value-recheck-20261108.log>)覆盖原18条literal／SHA Agent字节、7个合法与8个拒绝的当前状态快照，validateJSON与decodeJSON值语义一致；`python -B tests/fixtures/generate_protocol.py --check`退出0。两个先前临时观察器失败保留：[首条](<../../.data/logs/008-validation/agent-state-js-contract-20261108.log>)错误把成功时返回void、失败抛错的validateJSON当bool，[第二条](<../../.data/logs/008-validation/agent-state-js-contract-observer-recheck-20261108.log>)错误要求安全null-prototype解码对象等同普通对象prototype；只改临时观察器为显式catch和完整JSON值比较，没有改生产校验器、放宽负例或重跑业务。

生成JS已变化，R30的2148638768仍只作为其历史输入，不可用于签本批当前部署。下一动作是在原runner真实可取得lease后运行上述受影响Go组件并仅做一次新完整包资格化，更新本轮原生fixture精确ZIP／inventory后新建Host／client，再执行该原双Host状态闭环；不使用旧image／旧包冒签。R31／R32、005／006／T016和保留unknown均不因本次元数据新增重跑或清理。当前007仍只有USearch实际算法；Granite候选模型不是第二provider，T032–T036 FAISS尚未实际交付，原worker的模型／build／query也不代零业务prepare或纯coverage。此仅阻T017本地输入门，不阻其他任务。原26T／8V／27FR／11SC与任务承诺不变，仅T015／T016完成；该批次结束时R33仍为源码及JS已验、Go／真实原生未验。

### 原runner恢复后的实际续验

原runner随后实际取得原lease，不以进程元数据或探测锁判可用。[首条当前组件输出](<../../.data/logs/008-validation/agent-state-components-current-20261108.log>)中，原18条Agent字节及固定97 operation／20装配保护通过（protocol0.139s），但新增CLI测试三处把字符串直接赋给`*AssemblyAgentReason`而编译失败；没有执行后续原生操作。只修[该新观察器](<../../cmd/aboard-client/assembly_agent_state_windows_test.go>)为有类型局部值取地址，并以完整值比较替代指针地址比较；未改生产schema／权限或放宽负例。

[受影响差集续验](<../../.data/logs/008-validation/agent-state-cli-observer-current-20261108.log>) job `pwsh-9635bbb830fa444e`退出0：全部原Assembly CLI及新增五组状态组件5.971s，新增HTTP状态有限read／workspace关联与原Agent有限路由／原结果组件0.145s通过；已通过的protocol输入未变，复用其同次结果。随后一次新完整Agent资格化case8.43s／installation8.594s通过，保留新根`agent-fixed-input-1462832717`：Node24.22.1／Pi1.5.0／Cordis3.18.1，90 npm location、10,902完整文件、83实际license文件，expanded163637980、inventory2098337、central1406015、descriptor500、catalog1332字节。精确raw ZIP为`8042f17ba32452cde0be91ce0a9fc410dd35416f2e42909a88556e75651b3aef`，完整inventory为`8d1728fbda939af6f6a2a1774fc98177bf270a1c08b3787a01e55bc58b8b4060`，catalog语义revision为`2bb874be419f04e9b573280e93a74eb41fb196c3aad96508ecf505324efe112a`。原native准入逐字节重核完整CRC／source pins，旧2148638768未重标；这仍是合成受控本地包，不代正式publisher／许可／发行。

[当前产品构建与实际原生输出](<../../.data/logs/008-validation/agent-current-state-native-cli-20261108.log>) job `pwsh-bfd9c0e900374756`退出0，新建[Host](<../../.data/logs/001-validation/agent-current-state-cli-current-20261108/aboard-host.exe>)及[client](<../../.data/logs/001-validation/agent-current-state-cli-current-20261108/aboard-client.exe>)，未覆盖旧image。`TestAssemblyAgentCurrentStateIndependentNativeCLI`为18.75s／acceptance24.687s，根`.data/logs/001-validation/t023-1037968703`。同一原fixture在未准入、准入但未准备、实际准备、明确停用、Host1已知结束后独立Host2普通open及新显式prepare六个时点各三次真实CLI状态GET；精确核saved／selected／intent、preparation、独立callable及content固定not_observed。首次准备generation `1a41d7db-257a-430d-bd0c-cfee502add17`；停用／独立Host2普通open仍无runtime且不可调用，旧历史／组成／intent不变；只有新显式prepare产生`03a08aac-e634-4426-bb73-9120939a4e7d`。三次状态快照完整相同，闭库原动作全集严格只有原prepare／disable及该新显式prepare三条，排除GET或调查隐式准备；全部原业务／模型／索引／Apply／allocation／Session／消息计数零，两Host及原peer首次结束均已知。

本续验只闭R33这一实际消费者子范围，不是整项T013／T014或完整V05／V06：prepared但无execute的真实只读主体、并发换代／交付中撤权、未知／容量／其余重开负控、不同包／版本、Agent owned安装移除、Knowledge及两区两主体／Workbench仍按原门保留。R23–R32、005／006／T016仅按未变业务路径和原输入适用范围复用，不因新增只读元数据重跑全部业务；未处置旧unknown或部分移除owner。只有T015／T016完成，原26T／8V／27FR／11SC和全部任务承诺未改。

<a id="r34-agent-current-state-reader-rights"></a>

## R34：prepared当前状态的独立读取权与撤权

本批只补T013／T014／T023及V06的指定权限差集，不新增产品操作或要求。将[原实际Agent HTTP控制消费者](<../../internal/transport/http/assembly_agent_entry_windows_test.go>)包成默认不加观察的原入口与新增`TestAssemblyHTTPAgentCurrentStateReadOnlyAndRevokedSubject`，复用同一原生Store／Node／Cordis、正式组成、显式准入及prepare、原HTTP handler和受保护管道。仅把已有原session交付闭包提取供两个合成数据库主体使用；不是第二Windows用户、假Authorization、独立执行器、权限中心或业务循环。生产代码、OpenAPI、生成绑定、SDK及业务协议均未改，不新增业务执行权。

[实际输出](<../../.data/logs/008-validation/agent-current-state-read-only-rights-20261108.log>) job `pwsh-af6c584ecb1b418a`退出0，case8.00s／HTTP13.885s。沿R33当前完整资格输入1462832717及其精确ZIP／inventory，原native准入继续重核实际字节／完整CRC和source pins；Go-test-only变化不重新打包、重标旧包或构建无关产品。唯一实际准备generation为`b000e5fc-9e87-4dcb-b058-7ae874d29bef`。原主体A有当前execute时，状态为prepared／callable；原当前操作员经`SetPrincipalAuthorization`仅向不同主体B显式授本区workspace.read，原管道交付的真实B session读到同一精确runtime／generation／原operation，但callable=false、reason=permission_denied。B不能获得execute，尝试新key准备为403且按该key调查404，没有生成被拒动作事实，也没有借A的授权准备新代。

撤除B的当前read后，保留撤权前的真实Authorization直接调用原Native状态服务，得到ErrUnauthorized及完整零DTO；原B bearer经公共GET为403，结构化失败没有当前状态字段或精确generation／包摘要。回到A后完整状态与先前相同；随后沿原消费者撤A的execute，当前读仍为prepared且保同一runtime，但不可调用、原因为permission_denied。五个成功读取时点各三次GET均严格比较saved／selected／intent、preparation／独立callable／content固定not_observed、精确runtime及原operation，三次快照完整一致；同时保留原key、异义key拒绝、有权历史和原compound Close／WaitClose已知首尾。没有请求Session／Run／模型／索引／Apply；本批不另称已测完整业务计数，R33同一未变状态服务的原双Host零计数证据只按其原范围复用。

该结果仅是一工作区／两数据库主体的当前权正负控及撤权后读取，不是交付中撤权、并发换代、所有冷／unknown／容量分支或两区两主体全矩阵。原R33协议／JS／CLI组件、完整资格与独立Host状态消费者按未变SUT和部署输入复用；R23–R32、Workflow／005／006／T016不重跑主链，未处置旧unknown或部分移除owner。无需改变既有设计或任务承诺；仅回填本原证据与tasks，原26T／8V／27FR／11SC及仅T015／T016完成的状态不变。Knowledge仍仅阻自己的真实双输入、零业务prepare和纯coverage门，不设B／D全局前置。

<a id="r35-agent-current-state-late-read-delivery"></a>

## R35：原状态生成后的交付前撤权

本批只补T013／T014／T023及V06中Agent当前状态GET的一项late-auth差集，不增产品操作或业务要求。沿[R34的同一原生HTTP消费者](<../../internal/transport/http/assembly_agent_entry_windows_test.go>)新增`TestAssemblyHTTPAgentCurrentStateRevokedBeforeDelivery`，旧入口默认分支保持原过程。原Native状态服务、真实管道交付的只读主体、当前授权数据库和完整HTTP handler都不替换；不以单独调用dispatcher或假结果证明HTTP交付。

仅在[原Handler](<../../internal/transport/http/server.go>)增加默认nil、无公共配置的进程内观察点，并在[原有限派发](<../../internal/transport/http/assembly.go>)中仅命中getAssemblyAgentState：原Native状态生成、结果关联／严格序列化及dispatcher当前权检查已经成功，随后才观察，原`write`的序列化／当前路由授权检查／写出顺序未改。接缝不拥有producer、entity、权限、资源、生命周期或清理职责；不新增registry／pool／协议、SDK回调或业务循环。

[实际输出](<../../.data/logs/008-validation/agent-state-late-read-delivery-20261108.log>) job `pwsh-ff1183cebc5e4566`退出0：四组有限状态／原Agent路由与结果关联组件为HTTP5.858s；受影响的原R34分支case8.73s与新增late分支case6.22s均通过，实际两case合计HTTP15.102s。沿当前1462832717完整资格输入及精确ZIP `8042f17ba32452cde0be91ce0a9fc410dd35416f2e42909a88556e75651b3aef`，原native准入仍校验完整CRC及实际source pins；无生成JS、SDK或部署闭包变化，不重打包、重标旧包或重建无关产品。

新增分支先用同一观察点正控三次：B仅有本区read，实际生成的prepared／不可调用／permission_denied完整状态仍以200原样交付，与此前快照完全一致。第四次原Native与严格dispatcher成功之后，在同一原请求内经操作员的`SetPrincipalAuthorization`撤B当前read；随后原HTTP交付检查给403，结构化失败无当前状态字段、精确generation或artifact摘要。观察次数严格为三次正控加一次晚撤权，不是请求前就无权；未包装或重建生产者／Authorization／请求／HTTP尾。再核原保留Authorization为ErrUnauthorized及完整零DTO，旧bearer继续403；回到A时原完整状态不变，撤A的execute仍prepared但不可调用。late分支唯一generation为`a7e8fadd-b43e-45dc-88b6-5b06d9099c10`，默认原分支为`9141678a-765e-407c-abbf-58486e052dfa`；原compound Close／WaitClose与fixture原首尾已知。

没有请求Session／Run／模型／索引／Apply；不冒签本批完整业务计数、全部尾或排空。R33独立Host／CLI及零业务计数只按原产品输入与未变业务语义保留，不重签其image；R34指定旧分支因共享fixture变动已实际复验。仅签一工作区／两数据库主体下该GET的交付前read撤权，仍缺并发换代、其他公开结果／冷历史交付中撤权、完整两区两主体、Agent owned包生命周期及其他三域原门。原26T／8V／27FR／11SC、任务承诺及仅T015／T016完成不变；未清理或重派旧unknown／部分移除owner，不重跑未变005／006／T016主链，不设B／D全局前置。

<a id="r36-agent-current-state-original-publication"></a>

## R36：原生换代进行中与首Close未知时的当前状态

本批只补T011／T013／T021／T025对应的当前状态观察差集：旧Pi已截止、实际Eino发布ACK仍由原owner持有时，读取不能借旧runtime报告prepared／callable；确认或原尾unknown后应分别投影。直接扩展[R26／R27原屏障消费者](<../../internal/installation/assembly_agent_publish_wait_windows_test.go>)，复用[同一原native准备fixture](<../../internal/installation/assembly_agent_prepare_windows_test.go>)、原有限GetAssemblyAgentState及原受控30秒时钟，没有另造状态／发布／权限／资源owner或测试业务循环。生产、OpenAPI、生成绑定、SDK及原发布／首次关闭行为均未改。

仅将publish-wait分支的旧固定摘要切到[R33已完整资格化](<research.md#r33-agent-current-state-finite-read>)的1462832717输入：ZIP `8042f17ba32452cde0be91ce0a9fc410dd35416f2e42909a88556e75651b3aef`、inventory `8d1728fbda939af6f6a2a1774fc98177bf270a1c08b3787a01e55bc58b8b4060`。这是当前生成消费者的独立工件，不重标旧3dc输入；本批Go-test-only差异不重复打包／完整资格化或重建无关Host image，原实际准入仍执行完整CRC及source pins。固定Node、90处npm锁、10902个完整文件、双原SDK及合成LicenseRef边界同R33，非正式publisher／完整License或发行验收。

[实际输出](<../../.data/logs/008-validation/agent-current-state-original-publish-boundary-20261108.log>) job `pwsh-1ab01cb22df9488c`退出0，installation19.389s：`TestAssemblyAgentActualPublishReplyCallerBoundary`7.69s，`TestAssemblyAgentActualLatePublishReplyRetainsFirstCloseUnknown`5.55s。两分支都先真实准备Pi，再在同openEpoch保存组成revision2／Eino，持住同一原实体的真实、严格关联发布ACK；生产等待仍为30秒，计时边界由原时钟驱动，不把受控边界冒称墙钟长测。

每分支在边界前、30秒调用返回后及普通容量满额三个时点各读三次：完整快照相同，saved／selected／intent仍真、disabled假、精确新原operation／epoch／revision不变，preparing、无runtime、不可调用、content为not_observed。旧Pi确已截止，原pending／waiter／entity／source与action容量仍持有；三次同key／调查不重派，计时器及实际ACK各仅一次，读取也不新增容量或发布。已明确授execute的同一reader不代表任意prepared主体都有执行权，R34／R35的独立当前权与HTTP交付证据仍只按原范围复用。

已知分支明确释放实际ACK后，三次当前读取才转为prepared／callable，runtime精确等于原确认的新Eino代`c3ecb614-9524-4080-8931-6276ff098d4b`，不借旧Pi `bff54a8d-83f1-443e-88c9-77ac1bc9ad09`。只释放原action占用，进程／source未被读查询或动作完成提前结束；随后由原fixture完成compound Close／WaitClose与首尾，根为`.data/logs/008-validation/agent-preparation-native-59162579`。

unknown分支仅对本轮新图沿原成熟刺激制造stdin首次owner Close的os.ErrClosed，在实际OS Wait后才送已验证晚ACK；原动作仍unknown且无runtime。原SDK／OS／EOF观察不能抹除首次Close未知，随后三次当前读取严格为unknown／preparation_unknown、无runtime／不可调用，generation `9ee50441-b3d3-4b1d-865e-dfab83b9aafa`不被冒认为已确认。原process root／entity／source／pending／action／容量仍保留，同key只调查、新key被原unknown fence拒绝。新根`.data/logs/008-validation/agent-preparation-native-1870974471`按原owner保留，不shutdown／再Wait／重close／清理或重派；没有触碰任何旧unknown根。

没有请求Session／Run／模型／索引／Apply，原wire.runs为空的观察不代完整业务计数或全部尾矩阵。此批为原native状态服务在真实发布并发下的差集，不代另一次HTTP／独立CLI交付中换代、两个区／主体、所有cold／不同package版本或Agent owned卸载。R33–R35的公共消费者／当前权、R24的不同SDK业务、Workflow／005／006／T016及旧失败／unknown只按未变输入与独有范围保留，不重跑未变业务主链。原26T／8V／27FR／11SC、承诺及仅T015／T016完成不变。

<a id="r37-agent-current-state-workspace-isolation"></a>

## R37：当前状态两区隔离与逐目标读取权

本批仅补T013／T014／T023及V06中有限当前状态GET的两区／两数据库主体差集。在[同一原生HTTP消费者](<../../internal/transport/http/assembly_agent_entry_windows_test.go>)新增`TestAssemblyHTTPAgentCurrentStateIsolatedWorkspaces`及默认关闭的第二观察参数；旧R34／R35入口和默认分支不变。沿原公开Creator／Open建立空白W2，W1仍是实际Node／Cordis已准备的同一精确代；无新生产、契约、SDK或权限机制。

[首次实际输出](<../../.data/logs/008-validation/agent-current-state-two-workspace-isolation-20261108.log>) job `pwsh-862558758eb74342`退出1，case7.53s／HTTP13.402s：新观察器错误地认为交付时的workspace会永久限制bearer，即使B已有两区当前read也应403，实际200。按[原SQL](<../../internal/storage/sqlite/installation_auth.go#L43-L65>)，session确认当前主体／版本，每次另查显式目标的当前grant；[原Authorization](<../../internal/installation/auth.go#L287-L304>)才把句柄绑定到原owner scope。故只修新观察器，不改变生产权限或削弱合法负控；历史失败不改签。

[修正后实际输出](<../../.data/logs/008-validation/agent-current-state-two-workspace-authority-recheck-20261108.log>) job `pwsh-ba616f2b79324e8b`退出0，case9.28s／HTTP15.227s。B起初仅有W1 read，读W2为403且无状态／generation／摘要；操作员明确补W2 read并经原保护管道交付当前session后，三次W2 GET严格为空白rev0／unprepared／not_selected、无runtime／operation且不可调用，不借W1组成或发布。B无W2 execute；即使同时具有两区read，各自真实Authorization反向用于另一owner scope仍ErrUnauthorized，原Native W2结果与公共空白快照完整一致。相同bearer按合法W1当前权仍只能看prepared历史而不可调用，不凭交付目标制造不存在的权限边界。

W2经原Close／WaitClose已知结束后，有read的三次GET为409且无状态；只撤B的W2 read、保W1 read并取得当前session后，W2改为403而不泄露已关闭状态，W1仍返回原精确prepared代／permission_denied。随后沿原R34过程再核全撤read后的保留句柄零DTO、bearer403、原主体状态不变及撤execute后prepared但不可调用；唯一准备代为`0a0daecb-28d9-417e-b1bf-5fc840eb570f`，原compound Close及fixture首尾已知。

仅改上述原test；1462832717／固定Node及精确ZIP／inventory沿R33，原native准入仍核完整CRC与source pins。无生成JS或部署闭包变化，不重包／重标／构建无关image；没有请求Session／Run／模型／索引／Apply，不冒签本批完整业务计数。R33–R36未变分支与独有证据、Workflow／005／006／T016按原范围复用，不触碰旧unknown或部分移除owner。这里只签该GET的两区／两数据库主体当前权、句柄scope与已关闭区读取；不是完整所有操作矩阵、交付中换代、独立Host或Agent owned包生命周期。原26T／8V／27FR／11SC及仅T015／T016完成不变；文档收尾见[原集中入口输出](<../../.data/logs/008-validation/agent-state-two-workspace-authority-docs-20261108.log>)，不代远端CI／业务验收。

<a id="r38-agent-owned-package-consumer-removal-and-cold-history"></a>

## R38：Agent自有安装、原SDK消费、受阻与物理移除及独立新Host当前权历史

本批承接原T004／T010／T019／T025及V02／V08中Agent指定样本，不重做T015三轮三工具、Pi–Eino替换、Workflow物理移除或R37；不重开规格／任务、扩大权源或把Workbench／D整体验收设为前置。沿[原安装operation适配](<../../internal/installation/assembly_agent_install_windows.go>)、[原卸载适配](<../../internal/installation/assembly_agent_uninstall_windows.go>)、[完整闭库登记路径](<../../internal/installation/assembly_package_closed_windows.go>)与[原Native文件窄适配](<../../internal/platform/windows/installation_agent_package_windows.go>)，仅fresh安装8拥有完整ZIP及inventory推导的私有树。原Workflow两文件卸载机械复用同一闭区递归，未复制资源池／registry／执行循环；借用ZIP、home及Node永不作为删除目标。

### 当前输入、组件及失败边界

[原完整资格化](<../../.data/logs/008-validation/agent-owned-current-package-qualification-20261108.log>)退出0（case9.65s／installation15.567s），建立全新`agent-fixed-input-4015728863`：固定Node24.22.1／Pi1.5／Cordis3.18.1，90个npm location、10,902文件、83许可文件、展开163638002字节；inventory2098337字节、central1406015字节，公开descriptor500／catalog1332字节。ZIP为166450054字节，SHA `62680902c3b0a0d86ff675c8bd89ce3711aecb86485da8ddbafd44c8960b4433`；inventory SHA `fb508cbe1f54007cd0656d83a62b9eccd7d9a2bb688ff66c8f6bd3aab83086bc`；catalog SHA `b266ae202cfed8cf859d967bd68bbb38fc0acfedc535607195c0664cf08262a5`。完整CRC／原SourcePins／满ordinary下原key及FIRST ends均验。较1462832717展开多22字节，未定位具体部署文件、不以旧SHA重标或冒签全仓指纹；合成LicenseRef仍不是官方publisher／完整许可／发行。

[六个Native文件组件](<../../.data/logs/008-validation/agent-owned-native-primitives-20261108.log>)6.151s通过，合成sticky Close测试不冒充真实CloseHandle故障；[Agent闭库引用八族](<../../.data/logs/008-validation/agent-owned-references-resumed-20261108.log>)9.453s通过：停用仍选中、其他主体旧revision未决、跨16行页、原Run风险／retention、已知历史不永久扣字节、无法映射的schema7及legacy4风险拒绝、当前权／取消／只读零DTO。HTTP编译0.186s无用例仅证明编译。

| 原失败／输出 | 分类与保留结论 |
| --- | --- |
| [首轮](<../../.data/logs/008-validation/agent-owned-actual-loop-resumed-20261108.log>)76.31s；[当前资格后](<../../.data/logs/008-validation/agent-owned-actual-current-qualified-20261108.log>)91.94s；[原拒绝调用链](<../../.data/logs/008-validation/agent-owned-denial-callpath-20261108.log>)84.15s | 新观察器在安装回调中、原显式run.read授予前错误预期历史GET200；原authorizeRoute先拒403正确。只改该观察器为403并用已有内部read核空Session；授予后的原GET200保持，无新增grant或生产授权修改。三个失败根分别2690328140／2494372455／3074810270，未复用／补签关闭。 |
| [资格拒绝](<../../.data/logs/008-validation/agent-owned-actual-history-stage-diagnostic-20261108.log>)1.37s | 旧146实际准入503／CAPABILITY_UNAVAILABLE，未到安装；根2175719693保留。随后走原完整资格化建立4015728863，不弱化完整输入保护。 |
| [正确历史阶段后的实际失败](<../../.data/logs/008-validation/agent-owned-actual-correct-history-stage-20261108.log>)83.02s | 真正产品缺口：fresh8原Provider有限白名单遗漏8，配置400／INVALID_INPUT；根1752810791未复用。仅[原Provider DAO](<../../internal/storage/sqlite/agent_provider_config.go>)与[原Agent Run DAO](<../../internal/storage/sqlite/agent_installation_runs.go>)精确增8，3／4／5／7原义及6／未来拒绝不变；当前授权、CAS、DPAPI、secret-use及账本未替换。 |
| [独立历史首轮](<../../.data/logs/008-validation/agent-owned-removed-independent-current-history-20261108.log>)0.07s | 新观察器错用64MiB读取完整166450054字节ZIP，尚未启动Host／改源。仅分别使用公开descriptor256KiB、inventory8MiB与有界512MiB归档读上限，原精确SHA／FIRST Close不减；保留t023-1039213399，不重跑已验业务。 |

[原Provider／Run差集](<../../.data/logs/008-validation/agent-owned-original-installation-profile-20261108.log>)15.629s通过，含原账本／四类COMMIT unknown及旧Provider各族、新有限0–10／错误kind／nil矩阵；[轻量fresh8](<../../.data/logs/008-validation/agent-owned-original-provider-profile-20261108.log>)0.28s通过：未授历史403，原明确授权后200，原DPAPI配置及Provider绑定成功且无模型请求。不是安装或真实消费替代证据。

### 实际业务、物理移除及独立Host

[实际原消费者](<../../internal/transport/http/assembly_agent_owned_windows_test.go>)与[原输出](<../../.data/logs/008-validation/agent-owned-actual-original-profile-recheck-20261108.log>) job `pwsh-43348dc0f6f94db1`退出0，case119.32s／HTTP119.477s；成功根`.data/logs/008-validation/assembly-http-2864736527`。原当前operator显式安装／三次原key及by-operation保持原事实、安装仍不callable；完整10,902文件及archive在原私有树逐项核验。fresh8 source-witness将owned home／node传给同一原entity，完整资格后沿原Cordis／Pi SDK消费，不是只复制文件后继续借用源。

同一正式Agent／一个Session／一显式Run，在原首个已校验TLS模型回调保持在途时，卸载因scope_not_closed拒绝，未取消Run、未Wait制造排空，三次原key不重派且完整owned字节不变。仅释放同一原回调后，原Run完成两次本地合成模型步骤／一次QueryBusinessState、四条消息、正式结果／历史及旧key零重放。逻辑disable不改变组成，原compound Close／WaitClose与模型active0后peer FIRST end已知；停用仍选中再次拒卸载。普通open不自动恢复准备，用户明确保存空组成rev2并原Close已知后，才核全部登记／原闭区／全部DELETE pins、完整archive及每叶SHA，叶→逆序空目录→root／ZIP实际处置并确认原首尾，原operation提交removed。完整树与ZIP均不存在，借用源保留，重复原卸载／安装key只返历史、不删源／重装；同进程有权原Session／Run／消息／正式Agent读取仍一致。该单Run是本新增生命周期差集，不重签T015。

随后构建[新正常Host](<../../.data/logs/001-validation/agent-owned-history-current-20261108/aboard-host.exe>)，[仅编译／构建输出](<../../.data/logs/008-validation/agent-owned-independent-host-build-20261108.log>)不单签冷读。[独立新Host消费者](<../../tests/acceptance/assembly_agent_owned_history_windows_test.go>)在[观察器修正后](<../../.data/logs/008-validation/agent-owned-removed-history-archive-bound-recheck-20261108.log>) job `pwsh-a28ae3049ac54b4f`退出0，case1.78s／acceptance7.759s，新观察根t023-3039010338；只给上述成功且全部原尾已知的producer，不借flag／active0代原物理结束。未配置Agent发行的独立Host普通Open／新epoch，八个原公共Session／Run／by-initiation／列表／消息／正式Agent接口与闭库原事实精确一致；不加载或重建包、不重发业务。原Host正常Wait／stdout-stderr EOF／peer首尾已知后，经原typed owner配置只撤read与run.read、保其余授权；另一独立Host仍可普通open，但八个历史接口全403固定安全ErrorView、无正文／包泄漏。两次Host首尾及四次闭库copy均已知；完整业务／包operation／正式树不变，owned路径仍不存在、借用三输入SHA不变。它是一工作区同一主体当前撤权样本，不签完整2区2主体／交付中撤权矩阵。

### 复用、局部依赖及未闭门

原T015／T016、Pi–Eino、Workflow实际移除、R33–R37及其失败／unknown按未变输入和原独有范围复用，不触碰任何旧unknown／部分移除owner。原Workflow两文件删除与原业务语义未改，机械闭区抽取通过新Agent实际共享路径及当前完整编译，不重复其已验业务。当前T017刷新仍只有USearch2.19.3实际检索，FAISS1.12实际source／private部署缺失；Granite是NOT_ADOPTED embedding候选、不是第二检索。原offline loader／Sources／Resolve／ReadDerive可复用但不构成零业务native准备／发布或独立pure coverage；仅该接入缺两真实精确包、零业务准备／原发布资格与pure coverage端口，不阻Agent。

本批关闭上述Agent指定自有包主闭环；Agent包有限公开安装／卸载产品入口、不同包／版本、其余unknown／部分移除／首尾与完整容量／两区两主体矩阵、三域联合及官方许可／发行仍未验，不追加任务编号或勾选整项。原26T／8V／27FR／11SC、仅T015／T016完成保持。全域文档与所选checker／CI按[原集中输出](<../../.data/logs/008-validation/agent-owned-consumer-removal-cold-history-docs-20261108.log>)收尾；本地结果不代远端CI、Workbench接收、用户接受或整项008完成。

<a id="r39-agent-package-public-original-operation"></a>

## R39 Agent包有限公开产品与原accepted操作（2026-11-08—09）

### 本批范围及唯一契约

沿原T013／T014增加Agent包三个有限产品操作：预览、一次明确确认、按原key调查，以及`assembly-agent-package-preview`／`assembly-agent-package-confirm`／`assembly-agent-package-operation`三个flat CLI命令。四个严格DTO及三个path只维护在[原OpenAPI](<../../contracts/openapi.json>)，原五个消费者生成；当前固定100个operation／23个Assembly入口。预览是metadata及`referenceCheck=at-confirmation`，不扫描源、授权限、安装、激活或Apply；只有原committed／settled及相应packageInstalled／packageRemoved才报成功。accepted／unknown／rejected保留原结果而不报成功，不增加任意代码上传／解析器、registry、权限中心或资源池。

[纯预览摘要](<../../internal/assembly/agent_package_preview.go>)使用独立的`ABOARD/AGENT-PACKAGE-PREVIEW/1`域，绑定完整typed观察而排除self-digest；Workflow原域／字节不改。[有限公开适配](<../../internal/installation/assembly_agent_lifecycle_public_windows.go>)和原HTTP严格派发调用R38同一原安装／卸载／按key读取，保当前installation.operator、actor／精确包／base／原key优先、CAS及交付前再核权。CLI一POST不自动重发；正常查询不要求当前仍安装该包，不把历史成功当当前presence／callable或排空。

### 真实30秒缺口与最小原操作修正

原生消费分别证明完整安装和卸载均超过原30秒HTTP观察；不延长30秒传输、40秒子进程或180秒case界限，也不减10902文件、Flush、当前权或实际尾。公开确认现先由同一原owner完成当前请求准入、持久NEW accepted与原容量引用，返回该不可变原事实；同一原安装／卸载实现沿原reservation及WithoutCancel继续，原native同步调用保持。仅本NEW、已知COMMIT的原操作取得[不可序列化opaque附件](<../../internal/storage/sqlite/assembly_package_authorization.go>)，没有bearer／hash／session或冷恢复入口；正常客户端self-End不取消已接纳Host工作，但原DB／installation／tenant／owner principal、version／revoked及完整原操作在生产性使用和同一原Finish事务内继续检查。旧key、复制／错库／冷accepted、未知读或COMMIT unknown均不能取得／恢复生产性权；已知terminal Read不授新操作，unknown保原owner／句柄／容量、不清理重派。

卸载的[原登记读取](<../../internal/storage/sqlite/assembly_registration.go>)仍是一份原只读事务／SQL／keyset／lookahead／rows首尾实现；owner分支只允许该accepted uninstall附件，在同一事务查询前后重核当前主体与完整原row，读全部pending／registered及无grant／trusted-roots外登记，任何错误整页为空。原[分页及Workflow路径](<../../internal/installation/assembly_workflow_uninstall_windows.go>)和[闭区算法](<../../internal/installation/assembly_package_closed_windows.go>)仅接原操作当前权叶，默认原session分支不变；完整集合、域内引用、原锁／物理身份、全部DELETE pins／字节及首次结束仍先于removed提交，不复制查询或生命周期循环。

### 检查与新资格化输入

- [首批组件](<../../.data/logs/008-validation/agent-package-public-components-current-20261108.log>)退出0：完整预览10字段／独立域assembly5.755s，固定100 operation／参数体保护protocol17.649s，Agent新两组及Workflow原有限HTTP两组13.610s；无flag跳过的原native case不算通过。[CLI及Go字节](<../../.data/logs/008-validation/agent-package-cli-shared-contract-recheck-20261108.log>)退出0：六个新包CLI及原八Agent／六Workflow families10.470s，四DTO共享35组Go raw／SHA10.371s；[同35组JS](<../../.data/logs/008-validation/agent-package-shared-js-contract-20261108.log>)的validate／decode与原生成漂移检查通过。新corpus为11正／24负，原18组Agent字节不变。
- 生成JS字节变化后，[新完整资格化](<../../.data/logs/008-validation/agent-package-public-current-qualification-20261108.log>)退出0、case9.53s／installation9.709s，输入`agent-fixed-input-2152369123`：90个lock位置、10902文件、83份实际license文件，expanded163644372／inventory2098337／ZIP central1406015／descriptor500／catalog1332字节；ZIP `0deabbfb8de3762820b2bfc329b37cd3a18b6fa1dfbb4fee97b26c9b1b104d05`，inventory `68d991932baa314abb69588790c4d91b53349476e729390eb184e73f49a63cf1`，catalog `a8055721a08f2c79aae5346cb9670e4c637fc936edef2bd805c7660018092c83`。完整CRC／source pins、当前原operator、满普通容量下原key、已知首Close通过；后续Go修正未改变这些字节。R38旧401输入不重标；Synthetic LicenseRef不是官方publisher／完整许可或发行资格。
- [首轮原accepted authority保护](<../../.data/logs/008-validation/agent-package-original-owner-authority-20261108.log>)退出0、sqlite9.623s；新增19个install／uninstall authority families、原8个lifecycle及原8个registration families在[当前扩展运行](<../../.data/logs/008-validation/agent-package-uninstall-owner-registration-20261109.log>)分别通过，但该整条命令因下面新fixture错误退出1，不冒签整体绿。修正后[四个owner registration families](<../../.data/logs/008-validation/agent-package-owner-registration-fixture-recheck-20261109.log>)退出0、sqlite7.263s；[当前acceptance编译](<../../.data/logs/008-validation/agent-package-uninstall-owner-native-compile-20261109.log>)5.898s通过，仅编译不代native。覆盖self-End只保原操作、真实撤权／version、冷／旧key／copy／错库、原记录篡改、已知回滚、真实COMMIT flush unknown及粘性、205全状态100／100／5、readonly／零错误页／lookahead与不变原预算；SQL合成不代实际物理故障或排空。

### 保留失败与差集修正

| 原失败 | 分类、修正与保留 |
| --- | --- |
| 原prepare.lock忙，CLI第一次尚未进入Go | 环境；未探测／删除lease或杀进程，独立工作后观察原Go进程已结束，再由原runner取得；旧失败不覆盖 |
| 构建的`checksum database disabled by GOSUMDB=off` | 代理额外环境设置；仅移除非原runner的GOSUMDB=off，新目录重建，固定toolchain／校验不减 |
| 新bad-digest观察器把预期exit2的Wait错误判失败；根t023-2769886836 | 观察器；仅对齐原textCLI非零退出契约，保exit2／notSent／无结果全部断言，未进入安装；原依赖根不重用／补尾 |
| install原key09785cc9-34d3-4d69-88c8-b39a7d4c1322在30.1777602s unconfirmed；根t023-896031274 | 产品原同步等待缺口；仅改同一NEW accepted原工作与当前主体附件，不加timeout／重POST；旧根与原owner保留 |
| 新owned观察器重复全祖先walk导致180s失败；根t023-864728391、t023-6889944 | 观察器；一次根祖先检查，每个Readdir项拒native reparse后下降，同一原File owner／SameFile／size／32KiB SHA流／精确长度／首次Close覆盖全部10902文件及12054项；不丢extra／missing／type／预算负例或改共享helper。前次install已提交仅保部分证据，不签整case |
| uninstall原keyfb0203c1-3ff7-432e-b01d-400dc3577407在30.2138747s unconfirmed；根t023-65562540 | 独立证明产品同类缺口后，才将同一原accepted责任延伸至该有限卸载；原首次调用／依赖根保留，不续跑／清理求绿 |
| 新owner registration fixture在accepted uninstall后INSERT，触发`original package uninstall freezes registration set` | 合成输入顺序错误，保护正确；只把登记seed前移至原accepted意图之前，不改trigger／生产逻辑。坏lookahead后用新的原Current读证明rows／事务已结束，不删除冻结集合做“修复” |

### 当前原生公开闭环

[当前实际日志](<../../.data/logs/008-validation/agent-package-public-native-cli-uninstall-original-work-20261109.log>) job `pwsh-a3a3f7e2b1ca49f7`退出0，`TestAssemblyAgentPackageIndependentNativeCLIHistory` case127.63s／acceptance127.856s；新根t023-848273842。[新正常Host](<../../.data/logs/001-validation/agent-package-public-cli-original-uninstall-work-20261109/aboard-host.exe>)使用当前Go，原Client沿未变字节复用；不是构建代native结果。

安装原key`3dd2a29b-235b-4314-a87b-b03c0f0a5aa0`在166.9371ms完整200返回accepted／intentRecorded／unknown、CLI exit1及CLIENT_ASSEMBLY_UNKNOWN，原调用session／connection首尾已知；只有一次POST，随后今日权限只读同key，62.7030997s观察到packageInstalled／committed／settled。一次完整owned观察覆盖10902文件／12054项、全字节SHA、精确目录／reparse／额外项拒绝与原File首次Close，实际2.1646316s。原key确认及调查三次保持原事实；摘要篡改本地notSent、stale base不新建意图。没有组成、prepare、SDK、Session／Run、模型／tool、Knowledge或Apply隐式消费，原闭库计数／业务快照不变。

卸载原key`14611797-b436-49af-aa16-86f05d7f3754`在177.102ms完整200返回同类accepted，原调用首尾已知；仅一次POST、同key只读调查，47.7629008s观察到packageRemoved／committed／settled。完整owned树及ZIP物理不存在，借用五项输入摘要不变；重复原卸载与旧安装key只返原历史、不重建字节。原Host已知Wait／stdout-stderr EOF／peer首次结束后，独立正常新Host仍按当前operator读／三次重复两个原key，不依赖已移除包、不重派，原包意图／操作完整集合及空白8/7业务／Session／Run／模型／tool／Apply计数不变，两Host原首尾已知。此样本未实际做native operator撤权；其当前权／撤权／unknown资格是上述组件范围，不冒签完整两区两主体或交付中撤权。

### 复用与未闭门

R38完整owned消费者、真实在途／停用仍选中阻卸载、原SDK单Run、解绑后物理移除及独立Host原Session／Run／正式正文当前权历史，按未变底层业务／资源与独有分支复用；本批补实际公开／CLI及请求self-End后原accepted工作，不重跑T015／T016、三回合三tool、Pi–Eino或Workflow实际业务／移除。新authority只附原操作，不能变成权限中心或跨域业务协议。所有旧unknown／部分移除与本批失败根均不重用、不补Close／Wait／清理／回放。

本批完成上述有限公开操作终点，不勾完整T010／T013／T014／T019／T025或任何V；原26T／8V／27FR／11SC及仅T015／T016完成不变。不同包／版本、其余unknown／部分移除／首尾容量、完整两区两主体／late-auth／cold矩阵、官方publisher／许可／发行及三域联合仍未闭。T017仍仅USearch实际，FAISS实现及第二真实精确包、零业务prepare／原发布资格、pure coverage缺口只阻该接入，Workbench不作全局门。本批文档沿[原集中检查输出](<../../.data/logs/008-validation/agent-package-public-original-operation-docs-20261109.log>)收尾；本地检查不代远端CI、用户接受或整项008完成。

<a id="r40-original-composition-task-exit"></a>

## R40 原T001／T005有限承诺收口（2026-11-09）

### 原出口、复用范围与唯一新增差集

本批只关闭原T005正式组成承诺及其唯一前置T001，不重开规格／设计／任务生成。T001要求核定实际schema／profile、slot范围、有限公开及三域窄端口的交接和共享writer，不要求T002尚缺的三域官方发行或T017两个真实检索输入先完成；T005要求正式组成revision、精确绑定／非秘密配置引用、独立intent／disabled、原确认、基线CAS及不自动升级，不等于完整V03／V05。原任务正文、owner、依赖、编号及27FR／11SC不变。

T001按当前真实实现和原运行证据结算，而非因本批单测或文档绿灯通过：

- [原profile分配](<../../internal/storage/sqlite/schema_profiles.go>)与[设计7.1](<plan.md#71-原schema串行分配>)保C／006 schema5／format6、D／007 schema6／format7；008原明确新建workspace schema7／format8及安装7不重标，后续包操作仅显式新安装8，正常open不升级。R7、R31和R38／R39各自原输入上的真实创建／重开证据仍按其范围有效，没有新增版本或迁移。
- [原slot／精确绑定键](<../../internal/assembly/catalog.go>)和[同一Cordis Kernel](<../../runtimes/agent-js/registry.mjs>)区分替换scope与完整调用绑定：Agent替换scope不含provider／包／契约版本，精确调用含这些身份和generation；Workflow／Knowledge各沿原typed binding和独立业务端口，不合并业务协议、不建第二registry。R23–R27的原发布／截止／未知证据保留，不重复真实SDK消费。
- 有限公共操作仍是[R39](<research.md#r39-agent-package-public-original-operation>)单源100 operation／23装配及原五生成消费者，没有本批契约／生成物变更。共享契约／迁移／Cordis归集沿[原writer和局部交接](<plan.md#72-原owner依赖与交接>)；[006原T001](<../006-workflow-first-slice/tasks.md>)已承接的窄DTO／engine／grant／policy／profile范围直接复用，不再接纳或要求006／005整体完成。D缺真实实现／零业务准备／pure coverage只阻其接入；Workbench不是共享前置。本批这些共享生产文件零写，无在途半接口需要协调。

T005原[组成DAO](<../../internal/storage/sqlite/assembly_composition.go>)的生成DTO只持久化catalog revision、selection／ActivationIntent、精确bindings／packages和configId／version／digest，不接受活句柄／秘密。原actor／语义key先于新准入，保存由同一事务及CommitGate完成accepted、immutable revision、committed与late read／write；历史查询不重放。R7真实两个OS客户端同base一胜一CAS冲突、原key零重放及部分保存／准备分层、独立新Host普通重开，以及R31真实停用保留组成intent的证据复用；本批未改其生产／协议／依赖／工件，不以旧包SHA冒签新字节，也不重跑安装、三回合三tool、Pi–Eino、Workflow或卸载／冷业务历史。

唯一新增测试差集落在原[完整引用与不可变revision测试](<../../internal/storage/sqlite/assembly_composition_test.go>)：同一完整精确绑定／非秘密配置／intent=true组成，经原Agent DAO确认独立disable后保存内容不变；再保存下一revision，真正关库／重开后旧完整组成、最新revision及原disable确认均保持原值，原组成／确认／生命周期集合精确2／2／1，业务／Session／Run／对象及正式资源计数为0，并通过原cold schema验证。它只证明正式事实独立持久化，绝不声称该SQL fixture启动、截止或排空了真实runtime；其结果决定T005能否按原承诺闭合，未增加无来源矩阵。

### 当前结果与有限完成结论

[本次原runner输出](<../../.data/logs/008-validation/t005-formal-composition-exit-20261109.log>) job `pwsh-64417e2501104bb4`退出0，`^TestAssemblyComposition`六族全部通过，SQLite包6.218s；新增同存／冷读case0.06s。原配套CAS／scope／principal／preview／quota、late read／write、原key／fenced history及四个实际native COMMIT flush序位故障保护均通过；后者只签提交unknown／无重放，不代完整Host／排空／双进程验收。固定离线Go1.27.2／SQLite3.53.4与原runner未改；Sonic原标准库fallback警告不是产品失败。本批仅修改上述原test及原研究／任务状态，无生产逻辑修复、契约／profile／预算／权限变化。

据此T001、T005按各自原有限承诺完成；原T015／T016完成保持，其他22项及全部8V不借此勾选。T006／T009不同包／版本及原剩余发布差集、T010／T012–T014及各V实际未闭义务仍在原owner；原负例、次数、容量、unknown、最终联合验收不减。T017两真实精确输入／零业务prepare＋原发布／pure coverage仍仅局部缺口，官方发行／许可及Workbench未代签。旧unknown／部分移除／未返回资源不调查、重试、补Close／Wait或清理。

本批在原退出条件满足后集中沿[原文档入口](<../../.data/logs/008-validation/t005-original-task-exit-docs-20261109.log>)收尾；本地结构／合成检查不代远端CI、用户接受或整项008完成，不继续追加同域完善。

<a id="r41-original-kernel-task-exit"></a>

## R41 原T006单一Kernel承诺收口（2026-11-09）

### 原出口、已实现范围与真实差集

本批只关闭原T006：沿原RuntimeKernel／Cordis children及隔离service扩capability／slot和精确包／provider／契约描述、原handle CAS与分slot截止；替换key不含provider／版本，调用保完整绑定，Agent三项gate不外推到其他域，不建第二映射。其唯一依赖T001已由R40完成。T007控制／实体承接、T008产品串联、T009真实业务换代及T021／V04的完整验收不是反向追加给T006的前置；各自原承诺、负例、次数、容量、unknown与最终联合义务不减，不改任何任务正文／owner／依赖。

核对[原Kernel](<../../runtimes/agent-js/registry.mjs>)及[原装配测试](<../../runtimes/agent-js/assembly-agent.test.mjs>)后，没有发现需要新增生产代码或测试的缺口：

- 唯一Cordis root持有原children／隔离service；WeakMap只关联原opaque handle，未增加tuple→adapter、current或资源注册表。业务adapter取同一原service及原关联，不从看似current的元数据另选实现。
- Agent替换scope只含原installation／tenant／workspace／epoch、capability及slot；精确调用另外核provider、包ID／版本／摘要、runtime ID／版本／契约及generation。已有测试逐项改provider、包三个字段或runtime版本，仍在同slot用原handle替换，同时全部16个错误绑定叶都拒绝。Workflow／Knowledge保各自typed binding，不合并业务协议或复制Agent gate。
- stage失败或错expected原handle保旧；原同步publish在同slot原CAS中先截止旧准入再发布新代，之间没有await／外部调用。cutoff不可逆，旧句柄／原引用仍保留，不以截止、discard或业务End冒充取消、实际排空或释放。Agent的multiTurn、hostModelGateway、workspaceBusinessTools三项gate仍只约束Agent。

唯一需要补的当前性差集是：R23原六文件组件之后，R39扩过唯一生成绑定；故用当前绑定重跑同一六文件，而不是为显得有开发再改源码、造新case或重跑真实SDK／包闭环。[本次原组件输出](<../../.data/logs/008-validation/t006-original-kernel-exit-20261109.log>)退出0，110/110、fail／cancel／skip均0，515.3947ms；实际Node v24.22.1、Cordis 3.18.1。输入报告中的当前生成runtime为282242字节、SHA256 `75e47be68dff910c9aca9f9ffd38fb24745549452e63a7b59fa6490003636441`，原Kernel为14443字节、SHA256 `49feb6adaadbf45230b4810f763fe5e4011868ccf961a30a7ea82d0d757d32c6`。覆盖原registry、control、assembly-agent、Workflow、Knowledge及run-wire，保原严格字节／唯一泵、完整绑定／CAS、scope隔离、三项gate、stage失败、不可逆cutoff与原在途引用。可信合成adapter／字节端口及Knowledge组件只证本层，不代真实检索或SDK业务资格。

### 原实际证据复用与有限完成结论

T006并非只凭本轮组件或文档绿灯结算：[R23](<research.md#r23-agent-original-assembly-slot-and-consumers>)已有原native控制／entity同owner CAS及实际两个SDK三轮消费；[R24](<research.md#r24-agent-formal-provider-replacement>)已有正式组成1→2→3的不同SDK／新generation；[R25](<research.md#r25-agent-original-model-inflight-replacement>)已有原模型在途换代、旧晚响应E／F拒绝；[R26](<research.md#r26-agent-original-publish-reply-caller-boundary>)、[R27](<research.md#r27-agent-late-publish-first-close-unknown>)及[R36](<research.md#r36-agent-current-state-original-publication>)保各自原30秒pending、真实ACK及首次Close unknown／原图和容量持有证据。本批生产、契约、生成物、SDK、source pins及物理尾零写，复用仅限各证据原输入与独有范围；没有重跑三轮／三tool、Pi–Eino、Workflow、R38／R39安装移除或重标完整2152369123资格。旧失败、unknown与部分移除owner均不触碰。

据原T006实现承诺及上述实际证据完成T006，T001／T005／T015／T016保持完成。此前R23–R27及R40把T006／T009／T021共同留门的文字保留为当时进度；当前按原任务分别结算，不把不同release业务及完整V04／V07／V08删掉或签过。不同包／版本的实际业务替换、其余发布／首尾／容量分支及三域最终组合仍归原T009／T021及相应V；T017两个真实精确输入、零业务prepare／原发布和pure coverage仍只阻对应接入，不等待005发行、重证006或Workbench放行。

本批只更新本原研究及原任务当前状态，在原出口集中执行[原文档收尾](<../../.data/logs/008-validation/t006-original-kernel-exit-docs-20261109.log>)；不新增报告／任务／审批门，不因完整V未闭否定已验子范围，也不为本次有限收口再追加同域完善。本地检查不代远端CI、用户接受或008整体完成。

<a id="r42-original-control-lifetime-preflight"></a>

## R42 原T007接缝核对与runner占用（2026-11-09首次复验前的阶段记录，后续见R43）

承接T006已完成后沿原T007及后续依赖继续实施的要求。本轮没有发现需修改的生产缺口：原[实体创建与publication](<../../internal/installation/agent_runtime_entity_windows.go#L386>)先把同一实体接到[原OpenOwner](<../../internal/workspace/agent_runtime_lifetime.go#L37>)再启动，Workflow沿同一Kernel control和注册责任准备，不为注册建立业务Session；[原Workflow准备](<../../internal/installation/assembly_workflow_windows.go#L302>)先保留实际probe／原publication引用再启动。历史Agent命名的资源图及allocation reader不授Agent业务权限，也不是第二registry或池。

[原typed Run lifetime](<../../internal/installation/workflow_run_lifetime_windows.go#L92>)使用同一reservation及实际Invocation／Lease：等待原Invocation、核PhysicalEnded、JoinOwned与实际尾后，才完成原lease、installation end和Release；unknown保原引用，不把Stop、控制回复或调用返回当物理排空。R6无Agent能力的真实Workflow消费、R23同一控制实体、R26／R27／R36原等待及首次Close unknown、R38／R39实际消费和源尾等证据只按未变范围复用，不重跑SDK三轮、Pi–Eino或安装移除，也不签完整V08。

本轮拟针对当前Go／生成消费者互操作复验原6组OpenOwner lifetime、4组Workflow control及10组Run lifetime。job `pwsh-db526b30bca548b8`退出1，**尚未进入Go，20组均未运行**；原入口报 `The process cannot access the file 'E:\Workspace\aboard\aboard-host\.data\cache\compat-build\prepare.lock' because it is being used by another process.` 这是runner资源占用，不是产品或测试断言失败，不能计入通过。随后只读进程元数据核到同根原`TestActualLauncherLifecycle`的`cmd/aboard-launcher`测试仍在运行，命令带`-timeout 0`；截至03:28未观察到相关进程结束。没有探测／删除锁、结束他人进程、排队循环或绕过原runner，也未启动T007实体，旧unknown／部分移除／未返回资源均未触碰。

独立核对后续原依赖时，[有限目录](<../../internal/assembly/catalog.go#L40>)已把三域推荐根与实际artifact分开，缺发布输入时DefaultCatalog保持空artifact，由解析报告unresolved；[配置后的目录读取](<../../internal/installation/assembly_public_windows.go#L38>)不准入或启动。T002原文允许未给输入保持unresolved，不因D缺件设全局完成门。本次只读取了现有Agent完整2152369123描述和旧R6 Workflow描述，两者均明确`LicenseRef-Synthetic008Fixture`；后者旧ZIP身份不能覆盖R17的owned输入，合成资格不冒充正式publisher／许可或发行，也没有造Knowledge artifact。T002及后续任务不在本次据此勾选。

原tasks增量首次原子写入报`ReplaceFileW EIO (Win32 1175)`；定向读取确认原文未变后，同一局部替换重试成功，未改用其他写入方式或覆盖未知差异。

本轮生产、测试、契约、生成物及发布输入零写；T001／T005／T006／T015／T016保持完成，T007保留未完成及待运行的定向复验。runner可用且绑定输入仍有效后，沿同一原入口完成该差集，再按原依赖推进；无需重新授权、重新规划或重跑已证业务。文档只在本原owner及原tasks集中记录，由[原集中检查](<../../.data/logs/008-validation/t007-original-control-lifetime-preflight-docs-20261109.log>)收尾；该检查不代T007、完整V或008验收。

<a id="r43-original-control-catalog-preview-admission-exits"></a>

## R43 原T007与后续T002／T003／T004出口（2026-11-09）

### 1. 接续原依赖，不重开实现

R42只是当时runner占用的阶段记录，其[原集中检查](<../../.data/logs/008-validation/t007-original-control-lifetime-preflight-docs-20261109.log>)后来实际PASS230.126s（structure11.082s／checker230.125s／CI52.973s，原run-535293kq）；03:42只读观察原Go进程已结束，随后才重试原保护差集。首次重试误把Go选项直接传给项目PowerShell脚本，job `pwsh-267e520bd5ed4dde`报`找不到与参数名称 'count=1' 匹配的参数。`并在进入Go前退出1；这是本代理调用错误，不是产品或锁冲突。核[原入口参数](<../../tools/go.ps1#L1>)后仅改为`-GoArgs`数组，未绕runner或改helper。首次锁冲突、这次参数失败及旧unknown仍按各自事实保留。

[正确入口复验](<../../.data/logs/008-validation/t007-original-control-lifetime-project-entry-20261109.log>)实际PASS：原6组OpenOwner lifetime（workspace0.181s）、4组Workflow control及10组typed Run lifetime（installation2.552s），无skip。两种注册顺序实际走原Node／Cordis，Agent与Workflow共存、原global next sequence=7；原1MiB控制帧边界、scope、首次Wait、Stop不代实际尾、unknown不归还及one-shot dispatch保护均保持。control fixture的Session前缀为合成关联，不把它单独当无业务Session或SDK证明；无Agent业务的真实Workflow及实际消费／原尾仍仅复用R6、R23–R27、R36、R38／R39已验范围。T007按原实现承诺完成，不签完整V08，也不重跑SDK三轮、Pi–Eino、安装移除或新Host业务。

### 2. T002形成有限资格输入，不冒签正式发布

[原安装owner目录](<../../internal/installation/assembly_public_windows.go#L19>)一次冻结受信输入，当前身份读取，不以checkout或元数据自证准入；[三域recipes与空artifact默认值](<../../internal/assembly/catalog.go#L40>)只声明可替换根，不虚构Host插件或缺失包。当前必选为Agent runtime、Workflow engine、Knowledge source-adaptation与semantic-retrieval；默认optional为空，可选选择仍受同一有界图约束。包内完整lock是包内容资格，能力依赖图仍分别记录；范围／版本通配、URL／路径source、同id异摘要、超界及重复声明都拒绝。

| 输入 | 本次可引用的实际资格事实与原owner | 未给出的正式资格 |
| --- | --- | --- |
| Agent | [R39完整2152369123描述](<../../.data/logs/008-validation/agent-fixed-input-2152369123/artifact.json>)：精确`aboard.agent.pi@1.0.0`、windows-amd64、raw ZIP `0deabbfb8de3762820b2bfc329b37cd3a18b6fa1dfbb4fee97b26c9b1b104d05`；完整inventory引用与10902文件／163644372展开字节，原90个npm lock位置和83份许可文件闭包已实际资格化；Node24.22.1／Pi1.5.0／Cordis3.18.1，Eino0.9.22仍在原编译Host而非该ZIP内。来源、许可和全部精确摘要仍归[R39](<research.md#r39-agent-package-public-original-operation>)，不重打包。 | 描述明确`LicenseRef-Synthetic008Fixture`；合成受控资格不代正式publisher／许可核准或发行。 |
| Workflow | [R6固定描述](<../../.data/logs/008-validation/aboard-workflow-package.json>)保精确`aboard.workflow.eino@1.0.0`／windows-amd64／19,006,464字节及原PE SHA；R6 raw ZIP `d456ca741c31df99073bb0488d31033f1aae3204023c1fa061e24cadbe013993`、R17 owned ZIP `e2586296b31963a1af805bd1eea9a8c1ee6dcc2b124820179a588850ce22428a`与原006执行摘要是不同身份，不能互填。原Eino0.9.22固定依赖／入口／字节与[R17以后实际消费及R38／R39复用范围](<research.md#r38-agent-owned-package-consumer-removal-and-cold-history>)维持原证据。 | 当前描述同为合成许可；不由此宣布正式发布，也不以旧R6描述覆盖owned包身份。 |
| Knowledge | 本次未取得新增的可配置assembly artifact，目录保持unresolved；既有USearch wheel／模型或Granite embedding候选不当成第二真实检索发布包。 | 精确发布包、第二检索实现、无业务prepare／publication及独立pure coverage仍由原D输入与T017承接，只阻该接入，不作Agent／Workflow全局门。 |

T002原文允许“未给出的项保持unresolved”，本次结算的是有限目录及正确标识的资格输入机制，而不是要求所有正式发行先完成，更不是把上述合成输入冒称正式官方发行或已安装／prepared。现有[固定Agent配置与完整lock资格](<../../internal/installation/assembly_agent_package_windows.go#L92>)及[固定Workflow配置](<../../internal/installation/assembly_workflow_package_windows.go#L44>)只向同一冻结目录贡献显式输入，无第二registry、解析器、下载或任意安装。

### 3. T003唯一新增断言与T004实际准入复用

[原解析器](<../../internal/assembly/resolver.go#L50>)只接受带完整scope／身份／epoch／grant版本／期望revision的有界DTO，分别求精确包图与能力图，冲突拒绝全部参与闭包而非first-wins，保不依赖失败分支的完整根；拓扑序及全字段摘要规范化，缺件／环／歧义明确报告，不默认选最新版或偷偷换provider。读取／预览不接安装、资格化、Kernel factory或业务端口。

[现有15组catalog／resolver／摘要保护](<../../.data/logs/008-validation/t002-t003-original-catalog-preview-exit-20261109.log>)实际PASS0.251s，保空白、三域缺件、按需、required／optional、精确包与配置冲突、双图环、独立闭包、陈旧catalog、跨scope摘要及全部字节／节点／边预算。唯一缺口是原T003明确要求的“三域并存”正控：原完整正控仅Agent＋Workflow。只在[原TestResolveCombinedExactGraphsAndOptionalMissing](<../../internal/assembly/resolver_test.go#L84>)增加两个Knowledge合成元数据根及同包精确依赖，核三域四个精确binding／四包规范拓扑和调用输入不变，全部旧断言保留。[受影响单case复验](<../../.data/logs/008-validation/t003-original-three-domain-preview-20261109.log>)实际PASS（case0.01s／package5.727s）。这是纯metadata解析断言，不创造真实Knowledge包、资格、索引或ready，不改变生产、协议、锁、当前2152369123资格或既有SDK证据；其余14组同次未变源证据复用，不为新局部断言重跑整批。

T004原承诺是显式包准入及原操作调查，不把独立prepare、SDK业务或正式发行资格偷合成一次安装。当前[原准入](<../../internal/installation/assembly_agent_package_windows.go#L243>)先查同actor／原key及精确包，再沿同一installation事务／容量保留原owner，完整ZIP／文件／lock资格后才记原结果；[native源pin](<../../internal/installation/assembly_agent_package_windows.go#L368>)叶文件只share-read，源在复制／首次Close前不可变；无任意路径／URL／安装脚本／新业务授权。fresh8的[原安装与精确复用](<../../internal/installation/assembly_agent_install_windows.go#L85>)先原accepted及同一reservation，再原32KiB native copy／Flush／首次Close；已发生部分效果、当前权或结束／Commit未知保持同一owner／capacity，禁止清理、换key重放或伪installed。原1–7无自动升级，7的准入历史不冒充8的字节所有权。

T004实际产品路径直接复用[R39](<research.md#r39-agent-package-public-original-operation>)127.63s：当前2152369123完整10902文件安装、同key／查询不重复效果、caller已结束仍保原accepted工作、独立新Host原历史、最终物理移除与借入源不变；R38的真实SDK／源尾仅保原未变范围。原R39的authority／registration／lifecycle保护与R19实际部分移除unknown不抹去，但不把部分移除冒充本轮实际部分安装故障注入。本轮无新的物理失败／首次Close注入，也未签全矩阵或完整V02／V08。

### 4. 本批原出口与仍未到的门

T007在实际保护通过后结算；沿原依赖独立结算T002、T003及T004，原任务正文／owner／依赖／编号不变。现完成T001／T002／T003／T004／T005／T006／T007／T015／T016，余17项及全部8个V仍开放。下一原T008的前置现已齐备，继续串联层级状态与原意图承接；不把T002中明确unresolved的D发布输入扩大为其他原操作的全局门，T017仅守自身真实输入义务。公开整项T013／T014、替换、停用移除、重开及所有原完整门仍各守原承诺，既有失败／unknown／次数／负例／容量不减。

本轮仅原resolver test一处增量及原研究／tasks结算，生产、plan、spec、授权、契约、生成链、helper、locator及发布输入零写。按实际差集复用当前R39资格与原真实业务，不重新生成规划或制造接口／共享writer冲突；集中执行[本批原文档检查](<../../.data/logs/008-validation/t002-t007-original-dependency-exits-docs-20261109.log>)，不逐任务再跑全域。该检查只证明本地文档及其实际工具输入，不代远端CI、008完成或用户验收。

<a id="r44-original-layered-state-and-original-operation-reopen-exits"></a>

## R44 原T008分层状态、T011原关联与T012重开出口（2026-11-09）

### 1. 本次唯一代码差集与实际结果

沿T008已齐的T003／T004／T005／T007前置继续原任务，不重开规划或增加批准。仅扩[原HTTP实际消费者](<../../internal/transport/http/assembly_agent_entry_windows_test.go#L64>)的公共fixture：完整严格状态逐阶段比较，空白未选择→保存intent但包未准入→prepare无execute被拒且原组成不变→显式准入仍unprepared→增加execute仍unprepared→唯显式prepare后prepared／callable、content为not_observed→撤execute保留相同精确runtime但不可调用／permission_denied。保原三次同key／调查、异义409、当前权及原compound Close断言；只运行原基础case覆盖修改后的共同setup，不冒称另三个主体／交付／串区分支已重跑。

[当前实际复验](<../../.data/logs/008-validation/t008-original-layered-state-runner-return-20261109.log>)退出0：`TestAssemblyHTTPAgentActualAdmissionPreparationAndOriginalInquiry` 7.63s／HTTP包13.459s；generation为`0c8e4541-e5a7-4247-b74a-fe82e2d93ceb`，精确artifact为`3a6393dc937ed510ded78601e5982529e967f7377518f4a7522279fd4b84b158`。原native关闭已知；未请求Session／Run／模型／索引／Apply，不将“未请求”扩大成完整业务零计数矩阵。生产、契约、SDK／Kernel、plan、spec、任务正文／依赖、授权和locator均未改。

### 2. 旧资格拒绝、当前完整输入与复用边界

[首次实际命令](<../../.data/logs/008-validation/t008-original-layered-state-20261109.log>)在原HTTP消费者144行准入处失败503（case1.51s／HTTP7.408s），不是已准备或验权通过。定向技术字节核对表明部署的JS绑定已从282242变282384字节，SHA由`75e47be68dff910c9aca9f9ffd38fb24745549452e63a7b59fa6490003636441`变`466094015e2c2b08bccf834ccaeb458d1c5f90b6e6b4602475e9fc55cbd11891`；原完整source资格正确拒绝旧2152369123，不弱化校验、不重标旧包或重试其unknown根。R43及更早记录中的“当前215”保其当时输入，不用后来字节改签历史。

从已知关闭的旧archive读取单个绑定，与当前值作有界行／JSON比较：只改变四个Knowledge native request／response及其contract schema，将`aboard.knowledge.native/1`扩为同时接受`aboard.knowledge.query-session/1`；Agent／Workflow／Assembly schema未变。[原registry](<../../runtimes/agent-js/registry.mjs>)仍14443字节、SHA `49feb6adaadbf45230b4810f763fe5e4011868ccf961a30a7ea82d0d757d32c6`。这是复用下述原分支的输入差集，不是D全量复核。最初字符级比较不相称，已停止并收集该纯内存诊断job；archive已关闭，无产品资源或新报告。

按[原完整资格入口](<../../internal/installation/assembly_agent_actual_windows_test.go#L42>)生成全新输入，[资格日志](<../../.data/logs/008-validation/t008-current-binding-package-qualification-20261109.log>)退出0（case8.63s／installation14.534s）。[新1957374292描述](<../../.data/logs/008-validation/agent-fixed-input-1957374292/artifact.json>)为Node24.22.1／Pi1.5.0／Cordis3.18.1、90个npm location／10902文件／83份许可文件，展开163644514字节、完整inventory2098337字节、ZIP中央目录1406015字节、公开描述500／catalog1332字节；raw ZIP为`3a6393dc937ed510ded78601e5982529e967f7377518f4a7522279fd4b84b158`，inventory为`24aa9b9e50493a326828d3ec57e001e21ec6b378f447e24df252e186fa8cdf3c`，catalog为`7b34dce3dd7ed1f7ee2a3a0a32d0319a73e8bf9ee63a2bb48aad3c63d77e5375`。完整字节／CRC／lock／native pins、63个ordinary占用下原key和已知首次结束通过；只证包资格，合成LicenseRef／private版本不代正式publisher、完整许可核准或发行。

第一次用新输入复验在原runner的`prepare.lock`占用处进入Go前退出1；未探测／删除／杀进程／绕过该lease。随后观察到原Go进程已自然结束才按同一入口新日志复验，得到上节实际通过。此环境失败与首次503仍分别保留，不被后来绿覆盖。

### 3. 原出口、有效证据与未闭门

| 原任务 | 当前源码及原实际证据／本次差集 | 本次结算边界 |
| --- | --- | --- |
| T008 | 原精确检查、显式准入、组成／独立intent和纯状态读取已落；本次上述实际HTTP把各层及当前execute分离连成一条真实路径。原状态getter只读当前正式事实、精确现有publication／source witness和原record generation，不调用factory、prepare或Wait。 | 完成原编排与分层状态实现；不是三域业务、完整V03／V05／V06或所有计数的签收。 |
| T011 | [原30秒等待](<../../internal/installation/assembly_wait_windows.go>)及[Workflow原操作](<../../internal/installation/assembly_workflow_windows.go#L252>)保同一accepted／资源引用；[Agent公开观察](<../../internal/installation/assembly_agent_public_windows.go#L16>)只在原owner明确活着时投影pending，冷accepted或不可证尾保unknown，同key先读原事实。复用R7五等待分支及真实probe尾、[R26](<research.md#r26-agent-original-publish-reply-caller-boundary>)实际ACK持有／满ordinary／同key零重派、[R27](<research.md#r27-agent-late-publish-first-close-unknown>)及[R36](<research.md#r36-agent-current-state-original-publication>)实际首次Close未知／晚ACK保原图，和R39已接受原包工作及只读调查。 | 完成原持久关联、分项观察及调用方等待实现；不将caller返回、OS结束或历史confirmed当物理结束／当前callable。完整不同包／全部提交、发布及实体首尾矩阵仍归原T020／T021／T025及V。 |
| T012 | 定向重读[Agent普通open接缝](<../../internal/installation/assembly_agent_reopen_windows.go#L15>)及[Workflow原接缝](<../../internal/installation/assembly_workflow_windows.go#L512>)：仅当前execute、仍选中intent、原confirmed prepare及不同epoch／同revision／精确包资格进入同一prepare；disable／unknown／缺资格不尝试，inspect／历史／状态读不进此路径。复用R7 Workflow独立Host及[R16](<research.md#r16-agent-ordinary-reopen-and-package-persistence>)、[R31](<research.md#r31-agent-disabled-independent-native-cli-reopen>)启用／停用独立Host正负控、[R32](<research.md#r32-agent-unconfigured-package-independent-reopen>)新Host缺发行的原闭环；新输入的真实准备及known close由本次T008差集补核。 | 完成原安全重准备机制，不恢复旧权／句柄／generation或启动业务；完整V05各域、全部拒绝原因及业务计数仍未闭。未取得无业务prepare资格的Knowledge不冒充已有生产者，仍仅阻T017对应接入。 |

本次只把T008／T011／T012按各自实现承诺完成，原26个任务／8V／27FR／11SC及所有任务正文、owner、依赖、负例、次数、容量不改。当前共12项完成，余14项及全部8V开放。T009仍保不同包／版本及对应真实原slot出口缺口，T010依其原依赖暂不结算；T013还守T010及全部对应实际服务的原整项门，T014不借有限CLI子切片签全。T015／T016及原SDK三轮、Pi–Eino、实际owned安装／移除／新Host历史只按上述未受四schema变化影响的原范围复用，不重跑业务或同域追加完善；这不是用同包双SDK代签不同包／版本。

T018已具独立前置，可沿原V01继续；现有resolver缺配置存量证明（其注释明确DTO只含非秘密精确引用），当前环／缺件／冲突例与三域metadata正控不自行证明完整“配置缺失”等全部原因oracle，故不勾T018／V01。T017仍缺两种实际检索发布输入及无业务prepare／publication、独立pure coverage，只阻该接入与相应完整联验。旧unknown实体／root／首次Close均未重Wait、重Close、清理或重派。集中执行[本批原文档检查](<../../.data/logs/008-validation/t008-t011-t012-original-exits-docs-20261109.log>)，仍为本地文档／实际工具输入检查，不代远端CI、008完成或用户验收。

<a id="r45-original-pure-preflight-oracle-and-zero-effects"></a>

## R45：原T018／V01独立预检oracle与真实零效果出口（2026-11-09）

### 1. 原承诺、首个真实缺口与最小修复

本批沿原T018／V01，不增任务、接口或验收门。原resolver只把配置引用当精确非秘密元数据，DTO没有原配置存量证明，故语法及摘要正确仍不能回答规格所要求的“配置引用是否可用”；互相冲突负例不代配置缺失负例。当前真实Agent／Workflow描述均发布空`configRefs`，没有可复用的通用配置存量owner，不能按Host／模型名称猜可用，更不能为本批新增可用性map、配置库或权限中心。

只在[原resolver](<../../internal/assembly/resolver.go>)保留原冲突判断后，将不可证的非空精确引用报告为`missing_dependency`，原因含原configId／version／digest；剔除整个受影响闭包，保留独立根。空引用、原精确包／provider／契约、原保存幂等和旧历史语义不变。原Save仍在新操作准入时重算完整preview并拒绝issues，旧原key优先调查，不回写历史。技术假设同步原plan§3；无schema／生成物、领域协议、秘密owner、原配额或生命周期变化。

### 2. 独立纯oracle与原边界

新增[原模块的外部package测试](<../../internal/assembly/preflight_oracle_test.go>)：预期为手写三配方／四精确绑定／三包及Knowledge显式依赖，不调用resolver的图／key／摘要helper生成预期；另核空白、仅按需能力、完整输入不变。配置负例使用三个不同名字与同一精确version 7／digest，均指向实际受影响的两个Knowledge根并保Agent／Workflow；不把看起来像Host或模型配置的名字当可用性证据。缺包、错摘要、缺能力、错契约、环、歧义及非法平台／URL／路径／换行来源分别拒绝；原冲突负例保留。标准库SHA256独立核完整DTO摘要，契约／base变化要求新确认；原`TestPreviewDigestBindsEveryFieldExceptItself`另复核全部原字段。

实际构造并核63／64／65 artifact、127／128／129能力、255／256／257边，以及262143／262144／262145字节原JSON；未放宽64／128／256／256KiB，未截断清单。原runner[纯检查](<../../.data/logs/008-validation/t018-pure-preflight-oracle-20261109.log>)通过（assembly 6.565s，四个新oracle族及原选中解析／目录负例）；原摘要族在[调用变化后检查](<../../.data/logs/008-validation/t018-public-preflight-after-observed-owner-end-20261109.log>)通过（0.173s）。这里的Knowledge是纯metadata fixture，不是实际D资格、内容准备、正式发行或第三域生产者。

### 3. 真实公共预检／关闭态inspect与零效果

沿[原HTTP fixture](<../../internal/transport/http/assembly_entry_windows_test.go>)新增`TestAssemblyHTTPActualPreflightAndInspectHaveZeroEffects`，不造dispatcher或假执行路由：原fresh7安装／8-7工作区／受保护operator与原HTTP，无发行配置；空白、Agent、Workflow、Knowledge及三配方各预检两次，完整原组成仍为revision 0，无伪造可用绑定／包。原公开close＋WaitClose已知后再执行两次原关闭态inspect；原ShutdownWorkspaces、CheckShutdownReady及Store首次Close均已知，才制作有界私有只读副本。33个固定原表计数为零：组成／组成操作／准备、Session／消息、原Workflow／resource／model／tool／Knowledge／Apply事实及安装包／准入、run reservation／model dispatch。副本及SQLite原观察器首次Close亦已知；创建／注册／打开本身不被误报成“所有数据库写入为零”。未知时沿原guard保留，不重关原owner。

[实际复验](<../../.data/logs/008-validation/t018-public-zero-effects-original-waitclose-type-20261109.log>)两例通过：新零效果case 0.33s，受影响的原保存／重开／原key case 0.30s，HTTP包6.462s。原保存／重开仍保确认结果、不自动授权或准备；不可用推荐保存409后原完整组成不变。无Session／Run／SDK／模型业务重跑，也未把此fixture签成全部域的真实发布或完整V07／V08。

### 4. 原失败、复用与结算

两次新HTTP检查均在原runner取得兼容输入lease前失败（[首次](<../../.data/logs/008-validation/t018-original-public-zero-effects-20261109.log>)、[再次](<../../.data/logs/008-validation/t018-original-public-zero-effects-runner-return-20261109.log>)）：`prepare.lock`被另一进程使用，未开始测试。只看不到`go.exe`不证明lease空闲；没有手工探测／删锁、杀其他工作或绕过原runner。后续观察到另一调用过程结束才从原入口重验，日志名不构成其为lease owner或产品资源物理结束的证明。该次编译发现本批新fixture的`WaitClose`需要string而非protocol.UUID（assembly_entry_windows_test.go:300）；仅修为`string(closeID)`，保留原编译失败，未改生产类型、超时、断言或负例。同期已绿摘要族按输入差集复用，只重跑两例受影响HTTP。最初gofmt未加`-w`仅打印源码，随后仅格式化此受影响文件；未改helper。

本批delta只涉及原resolver、独立纯oracle、原HTTP验证与原plan／research／tasks。当前Agent工件1957374292及原资格字节未变；原SDK三轮、Pi–Eino、在途／unknown、owned安装移除与独立Host证据按未受此纯配置拒绝影响的分支复用，不重跑业务。旧unknown／首次Close／未归还实体均未重Wait、重Close、清理或重派。

T018及V01按原完整纯检查／实际零效果出口完成，原26T／8V／27FR／11SC、任务正文／owner／依赖／负例／次数／容量不变；当前13项完成、余13项，V02–V08仍开放。T020虽具原前置，其完整丢确认分窗／原事实保全仍须按原V03补齐，不能因读过源码或复用部分FSYNC／两进程证据便勾选；本批未修改或新跑该矩阵。T009不同包／版本、T010及其后续门仍开放；T017缺真实第二检索及相应无业务准备／pure coverage仅阻对应接入。集中运行[本批原文档检查](<../../.data/logs/008-validation/t018-original-preflight-oracle-docs-20261109.log>)；本地结构／工具输入检查不代远端CI、用户验收或008完成。

<a id="r46-original-unobserved-confirmation-and-local-knowledge-inputs"></a>

## 2026-11-09 R46：原T020丢确认差集已编写，实际共享编译阻断与T017定向输入

### 1. 原承诺、改动与尚未执行的出口

沿原T020／V03补“正式COMMIT已完成但原客户端未收到确认，独立新进程先调查原key”的真实缺口，不重开规划或重跑已验SDK／owned安装移除主闭环。唯一代码增量在[原双进程fixture](<../../tests/assembly/composition_process_windows_test.go>)：新增`TestAssemblyCompositionUnobservedConfirmationNewProcessInquiry`及默认关闭的私有确认丢失刺激。目标为原Handler／DAO生成200后才劫持并首次关闭真实HTTP连接、不交付确认字节；原调用进程已知EOF／Wait结束后，第二真实OS进程用自己的原受保护会话先GET原operation，再三次重复同key及异义409，核原revision／完整绑定不变且未准入／准备。原竞争case共用fixture，故待复验两例；不换生产Handler、路由、业务协议、原超时、容量或资源owner。

**本次未进入任何测试，上述新增case尚未证实。**[原runner输出](<../../.data/logs/008-validation/t020-original-unobserved-confirmation-20261109.log>)退出1，失败发生在`internal/installation`构建：

- [Knowledge产品声明:91](<../../internal/installation/knowledge_runtime_product_windows.go#L91>)：`undefined: krpRerankerLock`。
- [同一原闭包校核:369](<../../internal/installation/knowledge_runtime_product_windows.go#L369>)：`undefined: krpFrozenRetrievalClosure`。

本次没有产生该case的新业务根、操作或实际连接故障；不能将编译失败称为T020产品失败，也不能把预定的调查／零重派断言称为通过。运行时重启后原job内存记录已不存在，以保留的原退出码／日志核结；16:40左右定向重读当前声明并查询两个精确Go定义仍未发现定义，未无变化重跑。只需局部协调原Knowledge实现owner闭合这两个实际共享符号；不排除文件、补假类型、绕原runner或覆盖D在途源码，不要求D整体发行。编译闭合前，本次T020原出口不可签；这是实际共享构建冲突，与下述T017资格缺件分轴。

### 2. T017只读输入刷新：有新资产，不是新资格

只读核对采样截至本日早间；运行时恢复后没有以旧结果冒签16:40的新字节。原[依赖锁](<../../runtimes/knowledge/dependencies.lock.json>)已由1505行增至1848行，并出现FastEmbed／BGE重排分支。定向现存路径及长度为：

| 原输入 | 本次已核存在／长度 | 能证明的范围 |
| --- | --- | --- |
| [USearch2.19.3 wheel](<../../.data/knowledge/wheels/usearch-2.19.3-cp312-cp312-win_amd64.whl>) | 300166B | 固定wheel落盘，不代008受信ZIP准入 |
| [原私有CPython](<../../.data/knowledge/python-3.12.10-embed-amd64/python.exe>) | 104952B | 文件存在，不代当前完整ABI／安装资格 |
| [FastEmbed0.9.1 wheel](<../../.data/knowledge/wheels/fastembed-0.9.1-py3-none-any.whl>) | 150228B | 不再沿旧文字称资产未准备；重排不是第二retrieval |
| [BGE-base int8图](<../../.data/knowledge/rerankers/bge-reranker-base/280bcc27a84e0b898c251e06fddb25171bd9b101/onnx/model_int8.onnx>) | 278825308B | 固定图落盘，不代私有安装、原发布或零业务prepare |
| [Granite107m候选图](<../../.data/knowledge/candidates/granite-embedding-107m-multilingual/d6cffd338414d6a1c1f5decfad5fec62eebc90d5/model.onnx>) | 428102968B | 仍是embedding候选，不代第二检索或采纳结论 |

没有模型内容读取、重算全树hash、运行Go／Python／Node、下载或新资格签名。ignored输入的glob空结果不作“文件不存在”证明；第二检索缺项依据是原交付和精确端口，而不是全仓不存在断言。

### 3. 可复用原端口及T017剩余条件

[原Selection](<../../internal/installation/knowledge_runtime_config_windows.go#L53>)仍只接受`usearch`／2.19.3；JS枚举FAISS1.12.0不代实际实现，预定`runtimes/knowledge/retrieval_faiss.py`未交付、锁无对应固定输入，原[007任务](<../007-knowledge-first-slice/tasks.md>)T032–T036仍保其实际门。Query Session是实际业务端口：[原native query](<../../internal/installation/knowledge_service_windows.go#L224>)会embedding，新增rank为第二业务frame；不能把其成功换名为无业务prepare。`LoadKnowledgeRuntimeProduct`只是离线闭包／文件／PE factory，[原准备工具](<../../tools/prepare_knowledge.py>)的probe实际推理／建索引／解析，均不单独证明008零业务native准备与原publication资格。

[原HTTP窄接口](<../../internal/transport/http/knowledge.go#L23>)无独立pure coverage。`QueryKnowledge`内部的覆盖计算后还恢复发布并执行embedding，不能直接充状态getter。可复用的原事实读取是[ListKnowledgeSources](<../../internal/installation/knowledge_index_windows.go#L65>)、[ResolveKnowledge与ReadKnowledgeDerive](<../../internal/installation/knowledge_service_windows.go#L377>)的当前权及原事实／引用保护；这些不单独构成manifest与当前源的完整coverage观察。007已有同PID Query／CAS退休／单SRT新Host等原证据仅按原输入和原质量／容量子范围复用，不代完整质量／P95或新prepare。

因此T017仍需两个真实retrieval的精确受信包、零业务native prepare及原发布资格、独立pure coverage原端口／证据。新FastEmbed／BGE资产不能算第二retrieval；旧Query Session package `6506e64dd8bcdb3ba6a0a7720e4abd54bb759eb6ac09367f86acbb3947f84211`／config `6c19ce414970fe812ccf2d1e60eca7b44eafd757f1299756fcb1fc4d6d2d5e20`仅保旧输入历史，不续签D在途新字节。缺件仅阻相应008接入及其实际依赖，不要求007全发行、B／M4或跨仓Workbench接收。

### 4. 复用、未闭门与本批结算

R38／R39完整Agent owned消费／在途阻移除／实际移除／独立Host历史及R45原T018／V01保持原有效范围；不重复119.32s／1.78s／127.63s主闭环、SDK三轮／三工具、Pi–Eino或Workflow原消费。新增差集只触原T020fixture和本功能证据摘要，生产／契约／Kernel／原Go入口未改。T020及T017仍不勾选，13／26任务完成与V01通过、V02–V08开放均不变；原未知、首次Close不明、未归还或部分移除实体均未重Wait／重Close／清理／重派。完整文档及实际dirty工具输入继续走原集中入口；本批文档检查不代T020运行、T017资格、远端CI或008完成。

<a id="r47-original-composition-unobserved-confirmation-exit"></a>

## R47 原T020丢确认、新进程调查与V03结算（2026-11-09）

### 实际阻断变化与本次差集

R46的构建失败与16:40未找到两个定义保留为其当时事实。此次先核当前输入：[原owner新增文件](<../../internal/installation/knowledge_reranker_product_windows.go>)已提供`krpRerankerLock`及`krpFrozenRetrievalClosure`，[原product](<../../internal/installation/knowledge_runtime_product_windows.go>)也已有更新；不再把旧缺符号当作当前阻断。未修改D源码、排除文件、造stub或绕过原runner。此检查和后续成功编译只证明本次依赖可编译，不给新Knowledge模型／重排／包签008资格，也不续签R46所列旧package／config摘要。

本次沿原008 implement入口，仅运行[原双进程fixture](<../../tests/assembly/composition_process_windows_test.go>)新增的`TestAssemblyCompositionUnobservedConfirmationNewProcessInquiry`与受共同fixture影响的原`TestAssemblyCompositionTwoClientProcessesSameBase`。固定原Workflow PE为19,006,464 B，实际SHA256仍`aed153d0eff527f1d488bcc9ced0d7f068c779e762613fa1cee4f6e98bf20258`；固定离线Go1.27.2／SQLite3.53.4、原15秒HTTP及各观察／结束预算不变，不重新构建worker或执行WorkflowRun／Apply／T016、Agent SDK或owned安装卸载主闭环。

### 丢确认与独立调查实际闭环

故障位于原Handler已运行真实DAO／COMMIT并生成200之后、实际连接交付任何确认字节之前。测试包装器只截留原响应，Hijack同一真实HTTP连接并首次Close；不替换业务执行、回滚正式保存或伪造拒绝。实际客户端只有未观测结果，没有HTTP状态或正文；原客户端正常EOF／Wait已知后，才启动新PID、独立保护管道session及当前base1的调查客户端。

新进程先以原operationId执行GET调查，尚未重复POST即读到唯一revision1、原主体／key及完整精确selection／bindings／packages；随后三次重复原key只返同一原确认，异义同key409，当前组成与原历史完整相等。每次分别检查包未准入、组成key没有包操作、prepare调查404及saved-only不可调用状态，不将保存、安装、激活合为一个成功。两个客户端与原Host／工作区／pipe的原结束均由原fixture核已知；无kill、补Close／Wait、重派或旧unknown清理。

[当前原runner输出](<../../.data/logs/008-validation/t020-unobserved-confirmation-after-shared-definitions-20261109.log>) job `pwsh-fec1afac66ef4ab4`退出0：原竞争case1.27s，新丢确认／独立新进程case0.65s，assembly包7.866s。两个独立新合成根分别为`composition-process-2402009958`和`composition-process-1494531547`；均保留，不复用历史失败／未知根。R46原build退出1不被后来成功改写。

### 原V03逐项覆盖与复用差集

| 原义务 | 实际证据与本次覆盖边界 |
| --- | --- |
| 保存、关／重开、精确正式组成及原确认 | 复用[R40](<research.md#r40-original-composition-task-exit>)原六族6.218s、真实闭库／冷读完整旧组成／最新revision／独立disable及精确集合；[R45](<research.md#r45-original-pure-preflight-oracle-and-zero-effects>)受影响原公共保存重开case0.30s仍有效。本次没有改其存储、公共保存语义或生成DTO |
| 两真实进程同base仅一合法revision、原key与异义拒绝 | 本次实际重验原竞争case1.27s；不是Mock CAS或仅两goroutine |
| 安装已成但组成未成、组成已成但prepare失败，各项事实独立 | 同一原竞争case真实重验：原admission保留、stale保存未发生、原失败prepare后来的admit不重试、普通重开及原key不改原事实 |
| 提交已知未发生、已确认、持久化unknown／丢确认及新进程调查 | 复用R40原四个实际native COMMIT flush序位故障及原key／fenced cold保护；本次另补真实原200已产生但网络确认未交付，原调用者结束后新OS进程先调查、再重复而无第二revision／安装／prepare。持久化unknown与调用者未观测不能互相冒充 |
| 30秒未超界、恰达、仍未结束及pending／unknown、同key零新效果 | 复用[R7](<research.md#r7--恢复原任务后的实际安全差集与局部缺件>)原等待器五分支与实际probe原consumer尾，以及[R26](<research.md#r26-agent-original-publish-reply-caller-boundary>)、[R27](<research.md#r27-agent-late-publish-first-close-unknown>)、[R36](<research.md#r36-agent-current-state-original-publication>)原真实实体／ACK屏障、满普通容量及首次Close unknown。它们承接同一原等待／operation／资源图，生产30秒不变；调用返回不代结束或返额，本次不重跑或清理unknown |
| 旧Session／Run及其固定关联不被组成／调查重指向 | 复用[R24](<research.md#r24-agent-formal-provider-replacement>)原同open组成1→2→3与[原消费者断言](<../../internal/transport/http/assembly_agent_replacement_windows_test.go#L63-L96>)：原Session身份／runtime／cursor、旧Eino消息cursor12、三原Run key与调查、原runtime／generation／逻辑及物理结果、六次模型计数保持其原值；仅逐请求CorrelationId归一。R25另保原在途关联／晚响应E/F截止。这里签固定关联与零重放，不把在途正常结算字段冻结，也不借此签不同包替换或全部V04／V08 |

复用依据是本批唯一源码差集仍为原进程fixture；原SQLite组成／CommitGate／key-first／等待器、Agent固定Session／Run与SDK业务及原资源结束实现未改。R45仅新增未核配置引用fail-closed，真实Agent／Workflow工件的`configRefs`为空，不改变上述非空精确包、旧业务或确认输入。当前D补齐其原辅助定义使本批构建恢复，不改变这些原组成断言。历史资格与后来的新部署字节不混签。

### 本批结算与剩余门

据原T020及V03过程逐项结算，新增真实未观测确认／独立进程差集已闭合，T020完成、V03通过。V03定义不以第三域业务准备、全部发布故障或完整在途容量矩阵作新增前置；这些原义务分别仍由T017、T021／V04、T022／V05、T025／V08承接，没有删除其原负例、次数或最终组合。当前14／26任务完成，V01／V03通过；T009真实不同包／版本及其后续依赖、T017两真实输入／零业务prepare／原发布／pure coverage、完整公开权限与三域联合仍未闭。R46原T017样本保持其时点，本批不拿reranker源码存在或编译恢复宣布它已就绪。文档按原集中入口检查；本地检查不代远端CI、发行、Workbench接收、用户验收或整项008完成。

<a id="r48-original-slot-replacement-implementation-exit"></a>

## R48 原T009有限换代实现出口（2026-11-09）

### 原承诺与本批差集

本批回到原T009、FR-013／014／018／022及设计4.1：明确组成revision／slot替换、stage已知失败保合法旧代、先截止后确认发布、截止后unknown保关闭pending、不热迁移／复活原工作。设计本已明确支持同一受信分发中的Pi／Eino备选；此前把“先交另一包／版本”设成T009实现完成前置，是本会话额外加的门，本批撤回该解释，不修改原任务正文／依赖／需求或制造新ZIP版本。不同包版本、多slot并存及全部故障仍是原T021／V04的完整验证义务，不因此取消。

本批没有生产、测试、协议、SDK、工件或plan修改。重新核当前原实现及既有真实证据，只重验当前控制互操作：原六Node组件与四个有限native控制族；不重跑三轮／三工具、owned安装移除、独立Host历史或旧unknown。当前控制读的是现有部署绑定；它不把历史ZIP重签为当前发行输入。

### 当前原实现与新检查

- [原有限控制](<../../internal/installation/assembly_agent_control_windows.go#L125-L247>)stage验证完整精确绑定并在IO前承接原admission；stage不授新准入。publish在原`beginOriginalPublication`截止旧代后才走同一wire，只有严格关联且原process未处于停止／unknown的真实ACK确认新代；失败关闭admission、保留原pending／引用，不重试或复活旧代。retired截止重复为零IO，控制仍用原1MiB／sequence／pump／writer。
- [原entity](<../../internal/installation/agent_runtime_entity_windows.go#L260-L350>)在SDK取得和stage前保留原publication，stage引用在原CAS前入原资源图；同一原actor／operation只有完整tuple相同才复用，changed binding拒绝。stage已知失败没有调用publish／cutoff；publication失败保持原错误和引用，不迁移既有Session／Run或另造owner。
- [当前Node输出](<../../.data/logs/008-validation/t009-original-slot-replacement-20261109.log>)：固定Node24.22.1，原registry／control／assembly-agent／workflow／knowledge／run-wire六文件110/110通过，0失败／取消／跳过，600.5336ms。这是控制组件，不是新分发资格或三域实际业务消费。
- [当前原runner输出](<../../.data/logs/008-validation/t009-original-native-control-20261109.log>) job `pwsh-280438e205624fdb`退出0，installation1.675s：`TestAssemblyAgentControlFrameAssociationAndBounds`、`TestAssemblyAgentControlOriginalProductProviderReplacement`（0.70s）、`TestAssemblyAgentControlOriginalEntityPublication`（0.61s）、`TestAssemblyAgentControlUnknownOriginalAckRetainsPending`（0.20s）通过。原真实Node／Cordis／Eino SDK同一entity中的CAS、旧截止／引用保留、legacy Pi／Eino并存及同动作零sequence验证；Session前缀不是正式业务Run。controlled-eino／2.0.0只是该控制fixture绑定，不冒充另一受信包；错ACK producer为合成故障，仅签其pending／关闭／零新IO保护，不冒充实际物理排空。

### 原义务与有效实际证据复用

| 原T009义务 | 当前实现／实际证据及限度 |
| --- | --- |
| 明确新revision／同slot替换、完整绑定、无双current | 当前原控制及entity、110个组件／四native族；[R24](<research.md#r24-agent-formal-provider-replacement>)原正式组成1→2→3、真实Pi1.5→Eino0.9.22→Pi及同Session／三Run／三工具／独立Apply，保原key、消息与固定Runtime关联。是真实SDK替换，不是只改版本标签 |
| stage已知失败保仍合法旧代 | 原stage先于publish／cutoff的错误路径及Node既有stage／CAS负例；只保当前仍合法原代，不把已经撤权／截止者恢复。没有增加新的fallback |
| 旧工作不迁移，旧代迟到不能落新E/F或成功 | [R25](<research.md#r25-agent-original-model-inflight-replacement>)真实旧Pi模型回调保持在途时换Eino，原Eino消费完成后释放旧回调，旧E/F／结果被拒；旧Session／Run仍用其原generation。当前组成／SDK业务／原model/tool桥未改，不重派这个业务闭环 |
| 截止后真实发布pending／ACK未知保关闭及原引用 | [R26](<research.md#r26-agent-original-publish-reply-caller-boundary>)原实际ACK屏障及原30秒边界／满ordinary／旧key零重放；[R27](<research.md#r27-agent-late-publish-first-close-unknown>)与[R36](<research.md#r36-agent-current-state-original-publication>)实际stdin首Close unknown、OS／EOF及晚ACK后原图／pending／容量继续保留，新key拒绝。仅复用这些已证窗口，不触碰unknown原owner，不以调用方返回或逻辑结束签实际尾 |

复用依据是本批没有改原控制、组成、SDK、业务桥、等待器或资源结束代码；新检查直接核当前部署控制互操作，历史真实消费仍绑定其当次完整资格输入，不与后来的生成绑定字节混签。全部provider／包版本、多slot／disposer／首尾／cold及最终组合仍留原V04／V05／V07／V08，未削减负例、次数或容量门。

### 结算与后续原任务

T009按上述原有限实现出口完成，当前15／26任务完成、余11项；V01／V03保持通过，其他完整V不因实现勾选通过。T010原依赖现已满足，本批只定向核其同一原package operation、全tenant登记、selected／旧修订／其他主体未决及Run风险、原闭区／物理pins、实际FIRST ends后removed提交和unknown保留接缝，并复核原007删除正文barrier；未在本批新增卸载故障或勾T010。既有[R18](<research.md#r18-workflow-owned-uninstall-and-history>)至[R29](<research.md#r29-workflow-removed-current-history-rights>)及[R38](<research.md#r38-agent-owned-package-consumer-removal-and-cold-history>)／[R39](<research.md#r39-agent-package-public-original-operation>)仅按其原实际范围复用，下一直接沿T010原义务结算，不把全部V04或D整体发行反加前置。T017第二真实检索、零业务prepare／原发布资格及pure coverage仍只阻对应接入；不造Knowledge producer／配置authority，不代跨仓Workbench接收。文档按原入口集中收尾，本地检查不代产品完整验收、发行或008完成。

<a id="r49-original-disable-removal-and-history-implementation-exit"></a>

## R49 原T010停用／安全移除与历史实现出口（2026-11-09）

### T010原承诺与本批差集

沿原T010及FR-015／016／023／024核停用与真实排空的区分、包级预览／确认、所有登记和精确引用检查、实际尾后移除、unknown保原owner，以及卸载后的当前权历史与007正文删除策略。原T009已完成，T010不再被额外的完整V04或D整体发行前置阻塞；完整T019／V02、T025／V08及其他原验证义务不因实现结算取消。

本批没有生产、测试、SDK、协议、schema、工件或plan修改。沿R48已核的原有限Agent／Workflow卸载接缝和既有实际产品闭环，只补当前原Knowledge删除正文／冷读屏障检查；不重新打包、重派SDK业务、重跑owned安装移除或触碰旧unknown。没有新增Knowledge安装／prepare／coverage生产者，T017缺件仍仅阻对应接入。

### 当前原屏障检查

先定向读取[原正文barrier](<../../internal/storage/sqlite/knowledge_read.go#L55-L92>)及[原测试](<../../internal/storage/sqlite/knowledge_source_windows_test.go#L130-L227>)，再从原固定runner执行唯一`TestKnowledgeOriginalApplyVersionsStatesAndCold`。job `pwsh-0d455c579da14941`退出0，[原输出](<../../.data/logs/008-validation/t010-original-deleted-source-history-barrier-20261109.log>)case0.29s／sqlite0.468s通过。

该原fixture使用真实固定SQLite／原CommitGate和显式Apply，但对象见证与当前权回调是合成组件，不冒充native解析／冻结或新的三域资格。它验证active／retrieval-disabled保原不可变版本；deleted阻断Knowledge及普通资源当前／历史正文、普通列表不泄漏；同对象／摘要的无关source不被级联删除；已知原库关闭并冷开后屏障和无关历史仍成立。它只证明这些原读取／删除语义，不把停用检索解释为正文删除，也不把历史元数据保留解释为可绕007删除策略取正文。

### T010逐项义务与有效实际证据复用

| 原T010义务 | 当前原实现与实际证据／限度 |
| --- | --- |
| 独立停用、停止新准入但不冒称取消或排空 | [原Agent disable](<../../internal/installation/assembly_agent_disable_windows.go#L18>)与[Workflow disable](<../../internal/installation/assembly_workflow_windows.go#L414>)用原动作／key／资源引用及截止；只在已知正式结果后释放动作claim，不Stop／Wait或关闭仍使用的source。[R30](<research.md#r30-agent-original-disable-and-explicit-reprepare>)真实Agent旧历史不变、新Session／Run拒绝且零新模型／消息，只有新显式prepare恢复；[R31](<research.md#r31-agent-disabled-independent-native-cli-reopen>)停用后独立普通重开不自动准备。保存组成／intent不被停用篡改 |
| 显式包预览／确认，全部工作区登记、slot和未决引用检查 | 同一原installation operation、[完整登记读取](<../../internal/storage/sqlite/assembly_registration.go>)与[原闭区互锁](<../../internal/installation/assembly_package_closed_windows.go>)，不按客户端grant／roots过滤。检查所有selected（含disabled）、旧revision／其他actor未决、原Run各风险轴；完整集合稳定比较、原物理身份及关闭owner保持到决定。[R18](<research.md#r18-workflow-owned-uninstall-and-history>)实际验证roots外仍选中者拒绝；[R38](<research.md#r38-agent-owned-package-consumer-removal-and-cold-history>)实际Agent在途及disabled仍选中拒绝；205行／跨页等原组件只签其已验元数据范围 |
| 真实在途阻移除，已知全部实际尾后才删除及提交removed | [原Agent卸载](<../../internal/installation/assembly_agent_uninstall_windows.go>)及[Workflow卸载](<../../internal/installation/assembly_workflow_uninstall_windows.go>)复用原资源图／DELETE pins／完整字节验证／FIRST ends，不以逻辑状态或调用方返回代排空。[R19](<research.md#r19-workflow-actual-run-tail-and-partial-removal>)原Port保持时拒绝且不取消／重派，释放同一Port后才移除；R18两owned文件、R38完整10902文件树及ZIP实际移除，借用源不删。非本批新运行，也不冒充全平台首尾故障矩阵 |
| unknown／部分移除不释放、不回滚或重派 | R19真实stdin首次Close unknown由更早原授权栅栏拒绝新卸载，不能伪称生成了新卸载拒绝事实；真实部分disposition后ZIP已消失／PE仍在，原installed revision1、pending、原operation／File／容量继续持有，同key不再disposition、新key拒绝。仍保这些原owner，未重复Wait／Close／清理，不把后来其他根成功洗绿旧unknown |
| 包移除后保原确认／元数据，按当前权读取而不恢复旧插件 | [R20](<research.md#r20-workflow-package-public-product-and-cold-history>)原有限公开包操作及冷历史；[R28](<research.md#r28-workflow-removed-independent-run-body-history>)独立新Host读取原Workflow Run／结果／正式正文且原key不重执行；[R29](<research.md#r29-workflow-removed-current-history-rights>)另一当前只读主体正控及撤权零DTO／无新token。R38 Agent独立Host八条原历史正控及撤read／run.read后403，owned保持不存在；[R39](<research.md#r39-agent-package-public-original-operation>)原有限公开包操作双Host安装／移除／原key历史127.63s。均不需要加载已移除的旧插件；只复用其当次主体／输入／路径范围，不签完整两区两主体／late-delivery矩阵 |
| 不绕007正文删除策略 | 本次原SQLite／Apply／已知关闭冷读case0.29s通过，含旧版本阻断和同对象无关source正控；没有对删除正文另开读取fallback或资格化Knowledge producer |

复用依据：本批没有更改上述原停用、卸载、资源结束、共享登记、业务桥、公开接口或历史读代码；R48刚核原有限控制及现行接缝，既有完整实际输入／输出仍归各R的原owner，不把旧包摘要重签新部署字节。源码补齐或本次组件通过不代T017的第二真实检索、零业务native prepare／原发布资格或独立pure coverage；合成LicenseRef也不代正式发行／完整许可交付。

### T010结算与后续原任务

T010按上述原实现义务完成。当前完成T001–T012、T015、T016、T018、T020，共16／26项；V01／V03保持通过，V02及V04–V08仍开放。T013／T014继续守全部对应实际服务及原独立客户端交接，不代跨仓Workbench接收。下一直接沿已具原前置的T019／V02、T021／V04核真实差集与原完整出口；本批未新增不同包版本、全部三域、共享两区或完整首尾／late-auth／容量矩阵，不借T010勾选这些门，也不再把它们倒挂成T010实现前置。T017缺件只阻其对应接入；原失败、unknown、负例、次数及最终组合义务保留。首轮[原全域文档输出](<../../.data/logs/008-validation/t010-original-disable-removal-history-exit-docs-20261109.log>)退出1（310.338s）：structure退出1，报告本新增R49的`[duplicate-heading] 原承诺与本批差集 count=2`、`原义务与有效实际证据复用 count=2`、`结算与后续原任务 count=2`；独立checker-tests310.337s／CI66.453s均退出0。只将R49三标题明确为T010，不改原R48、业务输入、任务承诺或断言，不重跑产品；原失败保留，按原同base全域入口重新收尾。维护中一次原子替换返回`ReplaceFileW EIO (Win32 1175)`；定向读取确认原R48前缀仍在后仅原操作重试成功，未改用覆盖写入、权限放宽或回退路径。输入冻结后按原全域文档入口收尾，本地检查不代远端CI、产品完整验收、发行或008完成。

<a id="r50-original-two-workspace-shared-package-qualification"></a>

## R50 原T019准入／双区共享包卸载真实验证出口（2026-11-09）

### T019原完整义务与定向差集

原T004／T010／T011均完成后，沿T019／V02补实际错误字节、无当前安装权和另一区仍引用同一包的独有分支，不重跑已有效的Agent完整10902文件／SDK在途／owned移除／独立Host历史，也不重开规划。原V02要求共享包被别区或原实体需要时拒卸载；它不额外依赖T017、D整体发行或三域完整业务。实际实体持有与unknown仍复用R19／R38，完整换代、三域、首尾／late-auth／容量及最终组合继续归各原V门。

唯一代码增量为[原Workflow包公共fixture中的新case](<../../internal/transport/http/assembly_workflow_package_entry_windows_test.go#L166>)，原安装／移除helpers和产品接口未改。选原受控固定Workflow产物而不是重拷Agent包：同一真实Eino0.9.22／固定PE经原源pin、完整ZIP／CRC／摘要、原installation operation及原Windows物理文件owner消费；PE仍为`aed153d0eff527f1d488bcc9ced0d7f068c779e762613fa1cee4f6e98bf20258`。本次精确PackageRef归同次fixture及其已知关闭原库副本，不借R6／R17的不同raw ZIP摘要重签；合成LicenseRef／本地受控输入不代正式发行或完整许可交付。未发prepare、Run、模型或Apply，没有新的SDK／业务协议、资源池或registry。

### T019真实公共闭环与原事实观察

原固定runner、明确`assembly-http-workflow-image`输入、唯一新case，最终job `pwsh-0253c6c1460d4fdd`退出0：[实际输出](<../../.data/logs/008-validation/t019-shared-package-original-absence-recheck-20261109.log>)case2.25s／HTTP8.185s。新安装8／两个真实8/7工作区、原控制管道／SID见证／当前数据库主体及原HTTP入口；成功根`assembly-http-1978178667`保留，不清理旧根。

1. 在自有合成源ZIP逐字节保存后只翻转一字节，真实准入503；原`CheckShutdownReady`证明该已知拒绝的资源归还后才恢复同一源的精确原字节。原失败key恢复后仍拒绝、不重新资格化；新key准入成功但owned文件仍不存在。显式原包预览／确认才安装，完整owned ZIP与PE分别核其原精确摘要；同key三次及调查保原安装事实，不用文件存在冒签准入。
2. 两区各显式保存同一包、intent保持false，不自动prepare／执行；两区均原Close＋WaitClose已知。真实第二数据库主体只有A.read，经原受保护session交付仍无installation.operator：包确认及准入403；原current-operator DAO返回`sql.ErrNoRows`及零操作，证明未预留越权intent。原控制面撤销该主体后旧token仍403。不是伪造Authorization或把workspace grant当安装权。
3. 原owner只保A的客户端工作区grants，原保护管道重新交付其当前operator session；B组成GET确为403，但同一原卸载仍扫描全部tenant登记并拒绝。A显式重开／保存空组成／原关闭后再确认仍被仅剩、客户端不可读的B阻止，owned字节完整不变。恢复原owner当前B权限、B显式重开／保存空组成／原Close＋WaitClose后，两个旧拒绝key仍返回各自原事实，不因引用已消失重派。
4. 只有新明确原卸载key、两区引用均解除且原尾已知后，原物理移除提交committed／packageRemoved／settled；owned ZIP／PE实际不存在。三次同key不重删／重建，原安装key历史逐项不变，借用ZIP及固定PE摘要保留。
5. 原HTTP ServerClose、ShutdownWorkspaces、CheckShutdownReady、Store FIRST Close均已知后，仅从合成安装库私有`O_EXCL`副本、原SQLite ReadOnlyScratch读固定表并观察其首次Close：`capability_package=1`、`capability_package_admission=1`、`capability_package_lifecycle_intent=4`（安装／两次引用拒绝／最终移除）、`capability_package_state=2`；`run_reservation=0`、`model_dispatch=0`。不是读活库、SQL写种子或从逻辑状态推排空；本次没有完整其他域业务计数矩阵之声明。

### T019失败保留、证据复用与结算边界

首跑job `pwsh-51d6beb691454de3`退出1：[原输出](<../../.data/logs/008-validation/t019-original-two-workspace-package-20261109.log>)case1.56s／HTTP7.529s，新观察器`unauthorized package intent was reserved 409`错误地预设不存在操作的GET应404。沿原[Getter到原DAO](<../../internal/installation/assembly_workflow_install_windows.go#L71-L84>)核到原错误映射不构成操作事实，仅将该断言换为原当前operator的`sql.ErrNoRows`和零结构；403、摘要、全部引用、原尾、计数及资源断言均保留，不改产品／状态映射，不降低权限。失败根`assembly-http-1777492696`及原owner保留、不复用／重新结束；成功使用全新根。成功源码与原已验helpers共享，未改其他原case的控制分支；未因新的观察器错误重派旧SDK／真实在途或owned大包闭环。

按输入差集复用[R38](<research.md#r38-agent-owned-package-consumer-removal-and-cold-history>)原Agent完整自有包、实际SDK在途阻卸载／解除后全树及ZIP物理移除和当前权独立Host历史，以及[R39](<research.md#r39-agent-package-public-original-operation>)原公开／原生CLI完整127.63s及安装原工作／原key调查；本次补的是上述实际字节拒绝、两区共享及当前权缺口。R18／R19原Workflow当前引用、原实体在途、实际unknown／部分移除与旧操作／容量保留继续只按当次输入复用；不重签新工件、不重Wait／Close或清理任何旧unknown，也不以本次成功抹旧失败。产品／领域桥、准入与资源owner机制未改，原许可／正式发行、不同包版本、三域联合、全部late-auth／首尾与容量仍在其原门，不倒挂成T019新增前置。

T019／V02按本行原字节与存储闭环完成，当前T001–T012、T015、T016、T018–T020共17／26；V01–V03通过，V04–V08保持开放。下一核原T021／V04完整义务与真实独有差集，不把实现结算或组件通过签成其全验证；T013／T014仍守实际对应服务及独立客户端交接。T017两真实检索受信输入、零业务native prepare／原发布及pure coverage仍只阻对应接入，不等待D整体发行、B／M4或代Workbench接收。原任务正文／编号／Owner／依赖、次数、负例、容量和最终组合义务未变。文档维护一次原子替换返回`ReplaceFileW EIO (Win32 1175)`；定向读取确认原T009／T010表格尾仍未替换后，仅同一操作重试成功，未覆盖写入、改权限或走替代路径。输入冻结后沿原全域文档入口收尾，本地不代远端CI、联合／用户验收、发行或008完成。

<a id="r51-original-three-slot-replacement-and-confirmed-owner-failure"></a>

## R51 — 原T021三slot联合换代与确认后原owner首次Close失败（2026-11-09）

### T021原完整验证出口与仅有两项新差集

本批沿原T021／V04（Depends仅T009、T015）逐项复核，不要求T017真实检索先齐，也不另发包版本反加前置。原六Node套件已有精确绑定／CAS／stage失败／writer unknown／晚结果及005桥接负例；但Agent＋Workflow、单Knowledge与foreign-workspace正控，不能代同open三capability slot联合。原`cleanup=0`只证明Kernel不擅自调用adapter disposer，也不能写成disposer执行失败。仅在原[Workflow Node测试](<../../runtimes/agent-js/workflow.test.mjs>)补同open三slot联合，在原[Workflow控制测试](<../../internal/installation/workflow_runtime_control_windows_test.go>)补已确认新发布后原生首次Close失败；未改生产源码、registry、领域接口、公开契约、SDK／包构建或任何资源owner。

### T021当前原Kernel与原native失败证据

[当前六Node套件输出](<../../.data/logs/008-validation/t021-original-three-slot-kernel-20261109.log>)114／114通过，fail／cancel／skip均0，718.8664ms。新增联合case的Agent、Workflow、Knowledge三个目标各在一只真实Cordis Kernel、同四scope／同open内发布三种有限binding；新stage、缺失／伪造expected CAS拒绝、成功原handle CAS、目标cutoff的每个边界都正向读取另外两slot的同一原adapter。旧目标不可published但原stage引用仍在，目标新旧错binding／交叉handle均拒绝，0双current／串代。受控Agent包version及两个packageDigest变更仅为精确绑定组件输入，不冒充已资格新发行、第二检索或三域业务。

[新原生控制输出](<../../.data/logs/008-validation/t021-confirmed-publication-actual-first-close-20261109.log>)`TestWorkflowRuntimeControlConfirmedReplacementSurvivesOriginalReleaseFailure`15.42s／installation21.325s通过。原Node／Cordis、同原entity两次真实stage／publish／关联ACK先确认新代并截止旧代；其后才对**本次新原图**使用R27已有stdin故障刺激，原`stopInput()`首次owner Close实际返回`os.ErrClosed`，非伪造Wait结果。原Shutdown／entity Wait不报整体known，实际OS Wait及stdout／stderr EOF已观察，原进程根、entity和两publication指针仍保留；current仍为已确认新指针，pending为空、新旧均不admitting，旧代未复活、未回滚或改投。故障前已开启原fixture保留守卫，无第二Wait／Close、cleanup或重派。该case证明原Cordis进程／资源owner的确认后释放失败，不签native Workflow worker资格、SDK业务、排空或V08容量全矩阵。曾考虑的合成Wait-error方案在运行前撤出，未拿它充本行真实native失败证据。

### T021原V04义务逐项结算及输入复用范围

| 原V04义务 | 本批独有证据与仍有效的原证据 |
| --- | --- |
| 同open三slot并存、目标provider／包身份变化用原handle CAS且他slot继续可用 | 新联合三目标case逐边界同adapter正控；当前114还覆盖Agent provider／每个包字段／runtime version，以及Knowledge provider／三个digest和Workflow包的稳定slot与全精确调用键 |
| 错包／契约／generation／旧handle、known stage失败保合法旧代 | 当前原六Node套件全叶／foreign／gate／prepare failure／旧expected拒绝与正控；原R48四native控制族及原真实R24分支按未变核心复用，不新增另一发行前置 |
| 截止后publish ACK unknown、不得复活或重派 | 当前原writer-throw保原handle／stage、关闭准入与不可discard；复用[R26](<research.md#r26-agent-original-publish-reply-caller-boundary>)真实关联ACK持有跨原30秒及满普通容量、[R27](<research.md#r27-agent-late-publish-first-close-unknown>)和[R36](<research.md#r36-agent-current-state-original-publication>)实际首次Close未知／晚ACK仍unknown、原图及原容量不释放 |
| disposer／原owner释放失败 | 新case在真实新发布确认后触发原stdin首次Close实际失败；验证current指针不回滚、新旧准入均截止且原进程／entity／publication保留，不把Kernel不调用dispose或合成throw充此证据 |
| 旧代迟到不改投／不伪造业务成功或End | 当前原run-wire全部scope／gateway／receipt负例；复用[R25](<research.md#r25-agent-original-model-inflight-replacement>)原真实Pi model callback跨Eino换代、旧结果不能新增E／F或成功，原Session／Run关联与原返回尾保持 |
| 原005 bridge、多runtime及Session固定语义差集 | 当前原六套件legacy Pi／Eino与assembly隔离、同pump／序号／严格帧／原handle正控；复用[R24](<research.md#r24-agent-formal-provider-replacement>)实际Pi→Eino→Pi、三轮三工具／独立Apply、旧Session／Run固定关联及原key零IO，不重复SDK／owned闭环 |

当前Node报告绑定`host_runtime.mjs`286114B／`8fad664ceb61c1955c9f4b5496a8d1126813edbb68441b47b73d9c335e29567d`；对原已知关闭资格根1957374292的282384B生成表作一次有界只读JSON差分，13个变化schema均为Knowledge native query／rank／candidate类型，Agent／Workflow／Assembly无变化，原Kernel仍14443B／`49feb6adaadbf45230b4810f763fe5e4011868ccf961a30a7ea82d0d757d32c6`。此为原SDK／bridge差集复用依据，**不**把旧195包重签成当前字节资格；真实新包资格、三域联合及第二检索仍归原V07／T017。

### T021失败保留与本批结算边界

首个Go命令在Go／测试前因原`prepare.lock`被其他活动构建占用退出1，未形成新产品根或native结果；不探测／解锁／杀进程或绕原runner。只读OS元数据观测原其他构建parent及两Go PID后来均退出，属于可判别环境变化而非原租约／产品资源已归还证明；随后仅沿原runner执行上述新case并成功，不无改变地循环重跑。全部既有unknown根均未复用、重新结束、重Wait／Close或清理。

T021／V04按原本行完整Kernel／桥接／确认及释放故障出口结算，当前18／26，V01–V04通过；T022–T025的cold／两区两主体公开与交付中撤权、三域真实业务、真实尾与容量等原完整门未减少。T013守所有实际对应服务，T014为独立客户端材料／交接而非代跨仓接收；T017第二真实检索、零业务native prepare／原发布和pure coverage只阻对应接入。原26任务正文／编号／Owner／依赖、负例、次数和最终组合不改；只更新T021状态及本行原证据，不新增任务、报告、授权或第二规划。任务当前摘要的原子替换一次返回`ReplaceFileW EIO (Win32 1175)`；定向读取确认仍为原`R50当前`，仅原操作同内容重试成功，无覆盖写、权限变化或替代路径。冻结输入后执行项目原全域文档入口，本地工具结果不代远端CI、业务／用户验收或008完成。

<a id="r52-original-finite-public-client-and-independent-handoff"></a>

## R52 — 原有限公开族、原生选择保存与独立样例交接（2026-11-09）

### T013与T014原承诺及实际服务边界

逐项核原[HTTP派发](<../../internal/transport/http/assembly.go>)与[真实flat CLI](<../../cmd/aboard-client/assembly_windows.go>)同一23个有限操作：安装目录、两域原包准入及调查、原包预览／明确确认／原key、明确工作区组成预览／保存／读取／原key及Agent／Workflow状态、prepare、disable、调查。唯一[OpenAPI](<../../contracts/openapi.json>)及五个原生成消费者未改；每项均转发原已落地的Host原服务，不是通用invoke、插件自挂路由或metadata自报成功。原scope／身份／安装operator、严格输入、生成路由／关联、交付前late-check，一POST不重试及原key旧事实语义保持。T008／T010／T011／T012均已按原实现出口完成；原Agent／Workflow实际公共消费、独立原CLI／Host与包安装移除证据按R12–R14／R16／R20／R30–R39／R50原适用输入复用，不重跑SDK、10902文件owned或其他已验业务。

原T013的全部已声明有限操作与其对应服务已具备，不倒造未声明的Knowledge装配接口，也不将T017反挂成其前置形成循环。缺真实Knowledge输入时共享目录／预览仍诚实unresolved，不凭推荐、静态声明或业务Query签prepared／coverage；原T017仍须对应实际领域接入，联合V05–V08与正式发行不由此通过。

### T014唯一契约样例及当前组件检查

原[设计6.9](<plan.md#69-原t014独立workbench契约与样例交接>)直接交接唯一OpenAPI、原TS／JS消费者、23个命令及[六个固定UTF-8请求样例](<../../tests/fixtures/assembly_client_vectors.json>)；含空白、三个官方推荐、按需Workflow及拒绝native path负例。UUID均合成占位，接收方须以当前明确scope／epoch／base重新预览；这些不是令牌、秘密、可执行路径、安装资格或可重放确认，不写Workbench仓、不代其接收／联合验收。

新增[原CLI同文件样例case](<../../cmd/aboard-client/assembly_windows_test.go>)逐条核固定SHA、唯一生成schema、原路由／workspace.write、空白完整预览明确确认及缺发行输入不可保存。初跑仅因新测试漏`reflect`导入编译退出1；只补导入，未改生产／协议或弱化断言。[同入口复验](<../../.data/logs/008-validation/t013-t014-client-samples-original-import-recheck-20261109.log>)全部Assembly CLI通过（6.064s），原HTTP六族严格输入／路由／当前action／关联通过（0.174s）；初跑[编译失败](<../../.data/logs/008-validation/t013-t014-client-samples-and-finite-routes-20261109.log>)保留。当前原JS decoder也以同6份原始字节／SHA通过，原generator `--check`通过，未重新生成或修改绑定。这些仍是组件，不冒充下节真实进程消费。

### T014原生选择与明确确认的唯一新产品差集

当前原Host与client已用固定Go／SQLite及原runner构建于[本批原生产品目录](<../../.data/logs/001-validation/assembly-client-selection-save-current-20261109>)。新原生CLI case沿[原Workflow产品fixture](<../../tests/acceptance/assembly_workflow_package_cli_windows_test.go>)复用单Host、真实受保护peer、原创建与Open和原CLI，在新根`.data/logs/001-validation/t023-3861671435`[实际通过](<../../.data/logs/008-validation/t013-t014-native-original-complete-error-semantics-20261109.log>)（7.58s／acceptance13.472s）。真实目录只含既有固定Workflow，Agent／Knowledge推荐返回完整200但退出1／unresolved、未保存；空白→推荐Workflow→按需Workflow逐次保完整原预览及摘要，只有明确POST才保存精确revision1／2／3且intent=false。每次预览后原组成不变；各原key先调查再重复三次均回原事实，同key新语义返回原409／rejected／retry-none及`saveConfirmed=false`，最新revision3不变。状态始终unprepared／无engine／无prepare operation，owned ZIP／PE不存在；原peer、Host正常Wait／EOF及原Store尾已知后，原私有只读库副本核观察范围内业务表及生命周期记录为零，输入文件原字节不变。这里不额外声称全部安装op计数、第二Host或SDK／model／Apply执行；既有重开、当前分层状态／原动作及包生命周期按R16／R31／R32／R38／R39／R50未变范围复用。

本批真实失败按首因保留，不倒填产品缺陷：新测试最初把原`read`的`os.FileInfo`误当overflow，造成[编译失败](<../../.data/logs/008-validation/t013-t014-original-native-selection-save-20261109.log>)；只改正确身份／长度／原字节断言。之后[固定Worker检查失败](<../../.data/logs/008-validation/t013-t014-native-original-read-identity-recheck-20261109.log>)尚未启动Host，实际Worker仍为原19006464B／`aed153d0eff527f1d488bcc9ced0d7f068c779e762613fa1cee4f6e98bf20258`；原因是新用例误用仅接受001目录Host／client的检查器校008工件。只改用原有界、nonreparse、首次Close读取核同SHA，产品guard、输入与Helper均未改。[后续原runner](<../../.data/logs/008-validation/t013-t014-native-original-worker-identity-recheck-20261109.log>)曾在进入Go前遇原共享`prepare.lock`占用，无产品运行；仅观测Go进程元数据不代表锁或产品尾已知，不解锁／杀进程／绕行。

[原CLI组参失败](<../../.data/logs/008-validation/t013-t014-native-original-runner-reentry-20261109.log>)为新增case给安装级命令错加workspace，完整命令notSent／`CLIENT_INPUT_INVALID`；改复用现有装配CLI helper，未改路由／解析器／权限。[其后观察器失败](<../../.data/logs/008-validation/t013-t014-native-original-assembly-cli-helper-recheck-20261109.log>)是在所有正向保存及原key调查后，误把完整409响应要求为非零退出。原`businessExecution.setResponse`／`finish`对已知严格`ErrorView`保完整传输、退出0，不等于业务成功；只改新观察器用原完整响应helper，仍严格断言409、原key、rejected、retry-none、`saveConfirmed=false`、最新组成不变及已知caller尾，并在设计6.9向独立消费者说明此原语义。两个已启动但未走完整尾的失败根继续由原fixture保留，不重Wait／Close／终止／复用；最终仅在新根全闭环通过，未弱化负例、改生产或重跑SDK主链。

### T017当前局部缺件与本批未闭门

本轮独立只读刷新截至20:35的原owner：Selection仍只接受USearch2.19.3；[007原T032–T036](<../007-knowledge-first-slice/tasks.md>)仍未交固定FAISS发行／provider。FastEmbed0.9.1、BGE INT8、query-session/2、Tokenizers overflow及复合ModelSet是实际增量，但reranker不是第二retrieval。[worker](<../../runtimes/knowledge/worker.py>)完整分发仅parse／build／query／rank，无零业务prepare／describe／probe；offline loader／probe不证明Host资格化。原[Knowledge publication](<../../internal/installation/knowledge_runtime_control_windows.go>)可复用handle／tuple／CAS；原[只读published事实](<../../internal/workspace/knowledge_publication.go>)、来源清单／Resolve可复用，不是独立pure coverage。Query内计算覆盖后会真实query／rank，不能代状态getter。

此次只静态读取原端口／记录，未运行或hash D输入、未追其诊断、未触碰Host99932等未知尾。007当前记录的1771B配置／新package仅保其原记录时点，旧6506／6c19及195／215不套当前新字节重签。缺第二真实检索受信发行输入、零业务native技术prepare与原publication资格、独立pure coverage三项，分别阻原T017及其显式依赖的联合门，不要求D完整发行／B／M4，也不减少原负例、次数、容量或最终组合。原任务正文／Owner／依赖与26T／8V／27FR／11SC不变；本批新原生产品已按上述完整操作闭环通过，仅据原已声明实际服务和独立客户端承诺勾T013／T014，累计20／26完成。余T017／T022–T026与完整V05–V08仍开放；不把原CLI／材料交接冒充Workbench接收、两区逐动作late-auth、三域实际业务或正式发行。本批文档[首次原入口](<../../.data/logs/008-validation/t013-t014-finite-public-native-client-docs-20261109.log>)退出1（290.341s）：全域结构仅报新设计6.9两处`missing-link`，误写`bindings/host_protocol.ts`／`bindings/host_runtime.ts`；独立checker-tests与ci-tests分别退出0。定向列原bindings实际文件后，仅改为原[host.ts](<../../bindings/host.ts>)及[host_runtime.d.mts](<../../bindings/host_runtime.d.mts>)，不创建别名／新生成物、不改产品／样例／负例或重跑原生业务。修复后冻结全部输入，以[同base原全域复查](<../../.data/logs/008-validation/t013-t014-handoff-existing-bindings-recheck-20261109.log>)执行；初失败保留，本地输出不代远端CI、Workbench接收、正式发行或用户验收，008尚未完成。

<a id="r53-usearch-original-handoff-public-consumption"></a>

## R53 — 主USearch交付的原公共装配与独立只读状态消费（2026-11-10）

### T017本批原承诺与新增可执行交付

用户本批明确交付主USearch输入、真实零业务prepare／原publication及独立index-status，要求先消费，不等待FAISS或007整体验收。此前R52及随后静态阻断仅描述其原时点，不能继续将三项统称未交；原目标已按直接继续请求恢复，既有20项与V01–V04有效证据继承，不重审平台、Agent／Workflow消费、换代或卸载。原T017仍要求两种真实检索及原完整承诺，本批只关闭下列主实现可执行消费子范围，不勾整项、不改原任务／Owner／依赖。

精确身份与领域资格仍以[007当前交接](<../007-knowledge-first-slice/tasks.md#008-handoff-current>)和[完整输入manifest](<../../.data/logs/007-validation/assembly-knowledge-native-4262805839/knowledge-provider-inputs.json>)为原owner：764706字节／3887项，artifact `cd5b6095dad34ceb43715d851e4968021148dd35c477b768573a6814103af5bd`、logical package `9919da1dc1f099a42090f8851b474f1669c1213d50a5c7eff17d9446bc213bf1`、configuration `65bb14bcfe67152fafe8d5502bfbf0b34d482fcbfdc11bb605198f55501ac770`、ModelSet `21ce7a5633f18e256d0443070136524d4beae226e876ca31800b6a5926a0a2d7`分别核。工件是原完整输入manifest，不把logical摘要冒ZIP，不新增安装／注册／配置／资源owner。原factory按实际交付的source影像11457024B／`49c497d026045d23d407ed58a934b4f59cae5ad8b76ebd3a5a6263f6c9b2231b`及固定Granite FP32候选profile重新冻结，字节与交付manifest完全一致；不将候选profile冒质量采纳、第二retrieval或正式发布许可。

### T017主实现的唯一新增实际操作闭环

仅新增[原HTTP测试目录内case](<../../internal/transport/http/assembly_knowledge_entry_windows_test.go>)，未改D或A生产、worker、schema、SDK、权限、资源池或公开协议。新fixture沿原fresh安装7／工作区8/7、原SID／ACK授权与TCP HTTP：共享目录消费精确descriptor；可选`knowledge.semantic-retrieval`原完整预览无issues、一个精确binding／package，唯明确保存才产生revision1／intent=true。它不伪造尚未贡献的其他配方根或第二provider。

[原runner实际通过](<../../.data/logs/008-validation/t017-usearch-delivered-public-consumption-20261110.log>)（case18.47s／HTTP24.501s）：只有显式原Go领域`PrepareAssemblyKnowledge`生产新准备，沿同表原key、原resource、原native Wait／EOF／首次Close、Cordis ACK及SQL确认；新generation `3587761f-9f8a-41dd-956a-7a6586c828b9`、qualification `abb640c6f83dc39c482b0f3eb37bff3e3123c928ca8ba238260cf619dce1e4aa`，精确包／配置／模型身份保持。若超过原30秒只读调查同一key，不新POST、换key、取消或返额；本次已确认。三次原keyprepare和原GET返回同一完整事实，正式组成不变。原D资格[实际日志](<../../.data/logs/007-knowledge/knowledge-assembly-utf8-original-7c7d3fae23cd4142929e4beb747456cb/actual.log>)的2次Session初始化／0推理／0索引变化、原PID退出／Wait／双EOF／4309 pin首次Close及UTF-8修正按原范围复用，不重跑原业务或给008增加另一资格机制。

独立HTTP `getKnowledgeIndexStatus`在准备前后各重复两次，原严格DTO均为empty／全部覆盖计数零，无索引Runtime／manifest／operation／publication头；前后原snapshot完全不变，且不调用Query／Derive／restore／业务发布。由此实证prepare-ready不等于index-ready，更不等于检索质量通过；D原8/7跨区／撤权负例与其后7/6已发布状态HTTP子范围只按[原交接记录](<../007-knowledge-first-slice/tasks.md#008-handoff-current>)复用，不以warm业务后读取冒无业务基线或8/7全矩阵。

原server、ShutdownWorkspaces、CheckShutdownReady、Store首次Close已知后，才建有界私有O_EXCL副本／Sync／首次Close并以原ReadOnlyScratch观察；精确组成／组成operation／生命周期记录各1，另12张明确业务／索引／来源／Agent／Workflow／model／tool表为零，观察器首次Close已知。不额外声称安装Run／model池瞬时分账、所有三域计数或独立新Host重开；未请求Query、Derive、业务模型、Agent／Workflow业务或Apply。此新case一次通过，无失败产品根或补跑旧case；所有旧D未知Host99932／t023-1802472906及先前unknown根均未读取、重Wait／Close、清理或重派。

### T017子范围结算与后续原门

本批主USearch“精确输入→公共预览／明确保存→原无业务prepare与publication→独立只读状态”完整子闭环结算。原T017／T022–T026和V05–V08仍不勾：FAISS第二真实实现、其实际精确发行与替换、完整官方组合、质量／性能／资源及全部权限／容量／cold矩阵各守原承诺；不将D完整发行、B／M4或Workbench接收设全局门。下一沿已有可执行主实现补Knowledge正常重开／只读与跨域新增差集，未具备的分支单独保留；不再笼统等待“Knowledge未完成”，也不无限细化已通过的Agent／Workflow区域。原质量失败／约8秒冷首次和未闭性能门不因准备及状态绿灯改写。

仅回填原plan／research／tasks及本测试，不新建进度或交接体系。固定Go／SQLite原runner与相称编译实际消费已完成，原20个checkbox及26T／8V／27FR／11SC正文、locator／helper／Git与指纹安全网保护不变；集中冻结输入后运行原全域文档入口，本地结果仍不代正式发行、远端CI或用户验收，008未完成。

<a id="r54-knowledge-ordinary-open-exact-input-boundary"></a>

## R54 — Knowledge普通Open薄适配与原交付精确配置边界（2026-11-10）

### T022本批原接线与已过保护

沿原T012／T022已确认意图的普通Open义务，新增[Knowledge薄适配](<../../internal/installation/assembly_knowledge_reopen_windows.go>)，在[成功Open原入口](<../../internal/installation/workspace_open.go>)既有Agent／Workflow之后调用，保留其顺序。它只接受8/7、当前会话execute、全局最新confirmed prepare、同composition revision、不同旧epoch及当前原product的精确artifact／logical／configuration／model／provider／contract；停用、未知／pending、失败、缺product或身份不符不恢复。只生成原新operation key并委托同一`PrepareAssemblyKnowledge`重新检查输入、原native尾、Cordis与SQL，不恢复旧授权、publication、generation、索引或业务；GET／inspect／历史读取不触发准备，原30秒caller边界不取消或重派owner。未增加协议、安装／注册／配置／权限／资源owner。

[原runner回归与产品构建](<../../.data/logs/008-validation/t022-knowledge-reopen-component-products-20261110.log>)exit0：两个既有ClientOpen保护case分别0.40s／0.39s（installation6.765s）；原流程构建本批独立Host／Client到001-validation的新目录，未覆盖旧影像或重跑Agent／Workflow主业务。Host原KnowledgeRuntime配置已存在，未改其dirty配置文件。新增[两个独立原生Host普通重开case](<../../tests/acceptance/assembly_knowledge_reopen_windows_test.go>)拟以真实已确认种子、两次普通CLI open、每次原peer／Host Wait／EOF及Store首次Close后私有原只读副本，核旧行不变、新epoch／generation及业务计数；这些正向断言尚未实际通过，不由编译或源代码代签。

### T022实际拒绝、配置差集与未运行范围

[首原生尝试](<../../.data/logs/008-validation/t022-usearch-original-independent-host-reopen-20261110.log>)实际exit1，case14.54s／acceptance20.434s，停在当前原factory冻结结果必须与已交manifest／四身份完全一致的前置；根`.data/logs/001-validation/t023-3758914970`保留，未进入种子准备或启动生产Host。没有重用、补Wait／Close、清理或重派该根，也未触任何旧D未知Host99932／t023-1802472906。

新增观察器仅补非秘密digest／长度及最多八项相对输入差异，严格拒绝条件不变；其原入口重试在Go执行前因既有`prepare.lock`被占用exit1，当时未编译该观测增量、未产生测试根或日志文件，不造日志链接。只读OS元数据观察到其他Go PID71464／85604、父98320仍在途，不打印命令行、不探测锁、杀进程、删锁或绕过原runner；这些PID不被冒充确定锁owner或已知物理尾。

后续仅刷新[原D当前交接](<../007-knowledge-first-slice/tasks.md#008-handoff-current>)，仍无替换旧tuple的新技术资格；其新增四线程完整主门的失败属于原D性能／质量范围，不重跑或改写。上述三个原在途进程身份已不再出现，只作为环境变化，不冒确定锁owner或物理尾；经原`tools/go.ps1 -GoArgs`执行`test ./tests/acceptance -run ^$ -count=1 -timeout=120s`，[纯编译日志](<../../.data/logs/008-validation/t022-current-observer-compile-only-20261110.log>)exit0／acceptance6.082s、明确`[no tests to run]`，补齐新增观察代码的编译证据。没有选择本case、启动Host、调用factory／native准备或创建新验证根，不以此签独立Host、正向运行或输入兼容；原PREGO失败与先前实际拒绝保留。

交付manifest原header仍为`cd5b…`／logical `9919…`／configuration `65bb14bcfe67152fafe8d5502bfbf0b34d482fcbfdc11bb605198f55501ac770`／ModelSet `21ce7a5633f18e256d0443070136524d4beae226e876ca31800b6a5926a0a2d7`。当前[原D交接](<../007-knowledge-first-slice/tasks.md#008-handoff-current>)已明确新增Horizon四线程候选logical `a3d4ed8835eb1ba7ceb733a5667c6bced1f20da843ddb2803cc39b772fb7760b`／configuration `d85909eabf6f117ff29b9d1ad8c020714949c5751a77b96206e7a27ff43bb02a`，且旧工件严格保原tuple、不冒新候选资格或兼容。定向核当前[原配置函数](<../../internal/installation/knowledge_model_profile_windows.go>)与[原reranker配置](<../../internal/installation/knowledge_reranker_product_windows.go>)：Horizon `reranker_intra_threads=4`已进入唯一factory配置；仅在内存按两段原配置字节计算SHA得到同一`d859…`，ModelSet仍`21ce…`，与已交`65bb…`不等。此为公开配置字节核对，不是模型执行、全输入枚举、native资格或原被阻断的仓库指纹操作。未把旧cd5文件改名、改期望或重签为新配置，也未修改D线程、factory、worker或质量／性能门。

### T022子范围结算及原输入交接需求

本批关闭薄接线与原Open保护／构建差集；独立Host正向证明明确未验，原T017／T022–T026及V05–V08均不勾，已过20项与V01–V04、R53原`9919…／65bb…`输入下18.47s完整消费证据保持其有效范围。不是恢复“Knowledge全未交”的旧阻断，也不等待D整体质量／发行／B／M4或Workbench。继续该新普通重开分支只需原owner提供可按原tuple执行的精确闭集，或新tuple的完整独立工件与原零业务native prepare／publication资格交接；两条都不能用元数据、ModelSet未变或旧资格冒充。四线程真实质量／P95／aggregate及第二检索仍各守原门，不由本批选择或批准。

本批仅改原Open一行、该薄适配、原测试与原plan／research／tasks；不改原26T／8V／27FR／11SC正文、checkbox、Owner／依赖、授权、schema、SDK、公开协议或官方helper。相称实际失败和未验保留；输入冻结后集中执行原全域文档检查，本地结果不代远端CI、发行或用户验收，008未完成。

## R55 D冻结闭集核对与独立Host冷启动unknown（2026-11-17）

<a id="r55-frozen-usearch-handoff-and-host-cold-ready-unknown"></a>

### 输入变化与本次唯一重开范围

按本次定向核对授权，只判断D是否交付新的精确工件／资格；条件满足后只重开R54尚未通过的独立Host普通重开正向分支。交接入口为`.data/knowledge/provider-handoffs/usearch-826123dd50559d74/README.md`及同目录`handoff.json`，精确身份为：

| 身份 | SHA-256 |
| --- | --- |
| artifact／manifest | `826123dd50559d74c6fa9b5914f6b56675d2a67908149ccf100cffb66c1f92e3` |
| logical | `155a5afb73f3ba4f6e4a54be0da65fe06deb75f4cfa5f72a05f52962248272f4` |
| configuration | `d85909eabf6f117ff29b9d1ad8c020714949c5751a77b96206e7a27ff43bb02a` |
| model | `21ce7a5633f18e256d0443070136524d4beae226e876ca31800b6a5926a0a2d7` |

原`run-qualification.ps1 -VerifyFilesOnly`逐项核验3887项冻结输入的路径、长度与SHA，exit0，总计1,034,227,713字节；不是只查Git或manifest自述。D的`evidence/qualification-confirmed.json`及`evidence/frozen-consumer.log`记录该tuple的原零业务prepare、Cordis ACK／SQL确认、普通Open新prepare、实际native已知尾及之后只读查询零额外派发；原两case通过，不能移植其scope／epoch／operation／generation到008。本次据此解除R54“仅旧65bb闭集可用”的输入阻断，不重签旧cd5／9919／65bb工件，不复跑旧失败根。FAISS、质量／P95、007整体发行与第二真实检索各守原门。

### 当前产品与最小独立运行的实际结果

使用原`tools/go.ps1`、固定依赖及`GOPROXY=off`顺序构建正常Host／client，均exit0；没有改生产或测试源码。产品位于`.data/logs/001-validation/knowledge-reopen-008-5612895668db4a2d8a43360e5de7d3f2`，Host SHA为`d76ecd884c1a3828f0e7095c9f0364880903b3150729cee56f9d8339b7e28261`，client SHA为`caddbaa075a4214113d432f8047c93e04d397901e66245bf6391b71a30ce8799`。

前置两次调用错误分别保留：首次PowerShell裸`-o`参数绑定歧义在Go前exit1；修正为runner显式`-GoArgs`后产品构建通过，但`ABOARD_ASSEMBLY_KNOWLEDGE_INPUTS`误指`inputs`目录，fixture以`not the exact delivered Knowledge manifest/source/original Node input; no fallback`在种子／Host启动前拒绝（case0.00s／acceptance5.837s）。仅修正忽略区编排脚本的manifest文件路径和Windows原生FullName，复用刚构建的相同产品；未改精确身份、断言或等待边界。

修正调用后，唯一`TestAssemblyKnowledgeUSearchIndependentHostOrdinaryReopen`实际exit1（case33.96s／acceptance34.134s）。原始结果在`.data/logs/001-validation/knowledge-reopen-008-pathfix-471e41312a5f4affb829e22aa50cbda0/{ordinary-reopen.log,result.json,products.json,bound-inputs-before.json,bound-inputs-after.json}`；四项相关绑定输入前后无漂移。失败根`.data/logs/001-validation/t023-768771791`完整保留。

失败位置是`tests/acceptance/assembly_knowledge_reopen_windows_test.go:438`的第一次`w.f.start(t)`，原冷启动观察器在15秒边界报告`cold ready unknown; original root retained`。此前种子prepare、原shutdown／首次Store.Close及已结束私有副本观察均已成功；尚未连接CLI或执行普通Open。不能把此结果写成种子失败、普通Open缺陷或Knowledge缺陷，也不能据此宣布独立Host通过。该Host的ready及原尾保持unknown，没有清理、kill、重复Wait／Close或重跑该根。

已结束私有证据`assembly-knowledge-reopen/parent-ended-knowledge-detail.json`记录composition revision1、同一新tuple和唯一confirmed prepare：operation `c430a347-d23b-46b3-bc2d-3466fb387e65`、epoch `079fa4e5-193e-44c9-8842-3120ac5383e4`、generation `76a15a63-7ed5-4c33-a74d-f9cf9b4d2daf`、qualification `621bc555375e33f02e04e7873b6e23190a48cdaa255cbcdfb9359081a68f6cac`；观察范围业务／model／Run／index计数为零。它只证明本次新scope种子确认及结束，不代未执行的两个独立Host普通Open轮次。

### 有限结算与下一动作

本次delta是新冻结输入及精确资格；R53旧输入下消费、R54薄适配／原Open保护和既有20项／V01–V04按原范围保留。独立普通重开正向仍未获证，完整T017／T022–T026和V05–V08均不勾；第二真实provider可消费输入／native接缝仍缺，008未完成。本批到此停止，不增加测试轮次或扩大到其他未闭分支。后续只在有可判别的新观测或相关输入／源码变化时，区分Host未ready与观察器未获ready；先保留原unknown，再决定最小差集，不能加等待、改期望或无变化重跑。原历史失败／unknown及资格不重写，plan无新设计变化。

```
<!-- /specs-archive-body: research-r6-r55-implementation-evidence -->
