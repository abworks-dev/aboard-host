# 002 技术研究与决策 — designed / partial 技术实验

2026-10-20设计、2026-10-21技术实验。需求见[规格](<spec.md>)，授权只见[统一记录](<../../.specify/memory/authorization.md>)。R1–R6保留设计依据；R7–R119历次实施截面已整体归档至[archive](<archive.md#research-r7-r119-implementation-snapshots>)，当前工程结论见R120及R121–R127最新补验；当前进度只见[tasks](<tasks.md#当前状态>)，不把原型/局部测试当accepted ADR、完整M2业务或用户验收。设计期没有网络研究、依赖下载、系统策略修改或T008以后实现；后续实际范围及限制以各轮记录为准。

## R1 · 工作区双 profile 与窄安装升级

- 原目录 format2/schema1，见[定义](<../../internal/workspace/directory.go#L30-L40>)；[原校验](<../../internal/storage/sqlite/migration.go#L283-L343>)精确验证 SQL/ledger。保留原 SQL/摘要与 TEXT/1，禁止向旧工作区追加表。
- 新 M2 目录 format3、workspace schema2、objects protocol1；新建完整 workspace_002 genesis，不是对旧工作区执行 migration。API v1 增量，目录/数据库/API 分别编号。
- 用户另已批准持久预算所需的**仅安装库**显式演进：installation schema1→2，保留原 genesis 与 ledger 条目，追加唯一受支持步骤及摘要。新安装显式 init 直接构造受支持完整 schema2；普通 serve/open/inspect 不升级。schema1 兼容模式只提供原001能力及窄升级控制，不假称支持M2。
- 旧安装普通连接/原生认证仍需成立；当前安装 operator 先预览，再以原 key、安装版本/ledger摘要及预览输入确认。维护阶段拒新业务准入，实际排空全部工作区/流/回调/DB owner，保留原生安装排他及有界维护/调查通道。不能仅数 opened=0，不能杀未结束IO代替排空。
- 不改 schema1 的旧 SQL，也不在其上预先补 staging 表。设计为一个真实安装SQL事务原子加入新表/迁移ledger/预算初值及原升级key输入与结果。当前权限在可信事务视图核验，普通授权变更/创建同受维护门阻断；完成后的交付再鉴权。事务前拒绝不宣称持久admission；commit不明保留围栏及原key，不以存在新表推断全部成功。
- fresh 调查比较完整旧schema/原ledger与完整新schema/新ledger/原key精确记录。只能证明旧完整状态且原物理事务已结束时报告该固定转换未生效；新完整状态须匹配原key/输入才归其结果。不完整/不符保持unknown或recovery-required。绝不自动重放DDL/复制旧库/回滚替换文件。是否能可靠满足此三态、当前权限与控制通道是G201阻断门，不通过就停止依赖，而非扩成通用迁移器。
- 创建意图旧身份验证入口见[意图](<../../internal/storage/sqlite/installation_operations.go#L38-L54>)及[登记绑定](<../../internal/storage/sqlite/directory_binding.go#L26-L40>)。分别识别支持的身份digest/profile；M2创建输入独立域。未知/多义不默认旧格式，原key先于新UUID。schema2新增安装预算分配/调额与维护记录，不复用旧kind冒充新操作。
- 同安装M2 register/relink必须有该安装原创建绑定和原预算分配，验证同一物理实例/旧locator已停及CAS；普通复制不获写权。无原绑定的外来M2明确unavailable，不开放跨安装导入；001登记保持。

## R2 · 随机对象ID与真实字节

- objectId为服务端随机UUID、本区归属；对象摘要是SHA-256(rawBytes)，允许空对象/NUL/BOM。逻辑名称不参与物理路径；不做全局/跨区去重、hash存在性查询。
- 先持久非正式意图及保留预算，固定opaque最终文件CREATE_NEW、unready；有界流写、真实FlushFileBuffers、重开冻结同一物理对象并核全字节，才持久ready。无rename覆盖发布；存在不等于ready，ready不等于正式引用。
- [安全相对子项](<../../internal/platform/windows/directory_windows.go#L318-L400>)已有parent pin、拒reparse/hardlink及物理ID；[PinFile](<../../internal/platform/windows/directory_windows.go#L188-L194>)只允许descriptor/DB。新增对象/投影专用窄接口，禁止放宽为任意路径入口。
- 每次正式引用及下载重新冻结最终文件、完整核hash/length，并保持同一不可改写/替换句柄至事务/流交付真实结束。客户端hash、旧ready行、只比长度都不代替。
- G202要实测短写/Flush错误、同长异字节、删换/硬链/reparse/非继承、进程中断。文件Flush不证明目录项/硬件断电耐久；DB与文件没有跨文件事务。

## R3 · 本片局部字节协议与单一正式事务

RESOURCE/MANIFEST只描述本片文本附件载体，不是未来Agent/Workflow/Knowledge/页面的公共schema。可复用的是单一提交owner及安全/版本约束，不预建泛型资源平台。领域落点只由[总体范围](<../../docs/product.md#91-领域覆盖与待确认落点proposed>)拥有。

- [旧摘要](<../../internal/digest/digest.go#L143-L225>)保留TEXT/1、CANDIDATE/1、SAVE/1及全部旧向量。对象二进制不走拒NUL的字符串编码。
- 新独立域/精确布局见[模型](<data-model.md>)。一份固定expected bytes/hash，Go与Python独立消费者；不是生成器现场自算预期自证。
- [原正式gate](<../../internal/storage/sqlite/commit_gate.go#L236-L361>)已有原key优先、持久admission与正式事务。M2在此owner/事务中加入完整版本/引用，不建立第二保存器。
- [调查](<../../internal/storage/sqlite/workspace_operations.go#L76-L138>)仍依据可信新视图和原证据定已提交/未提交/仍未知，不重放；对象/投影存在不授重试权。

## R4 · 已确认恢复方向与待评审有限产品profile

### 决议及被否决草案

用户已确认：有限安装总预算＋每区分配，当前安装operator显式查看/预览/确认有限调额；**不新增清理**。1MiB只为合成测试参数。4终身M2槽、128永久候选、128累计投影代、1MiB产品上限均不采用；其依据只是夹具便利，可能四次失败创建或128次预览就永久拒服务，无安全恢复路径，不能换几个大常量继续同一语义。

### 三类约束与资源依据

- 既有[OperationCapacity](<../../internal/workspace/reservation.go#L8-L11>)与[准入](<../../internal/workspace/reservation.go#L67-L88>)仍是唯一运行期owner：区32/安装64、ordinary31/63，实际最后引用结束才释放。不得额外建上传semaphore或每目录全局池。
- 产品参数**proposed，随plan评审而非已证实支持**：单对象默认16MiB/受支持硬最大64MiB；一版默认32项/合计64MiB，硬最大64项/合计256MiB；每区保留分配默认1GiB、最大16GiB，安装总额默认8GiB、最大64GiB。默认有效候选128/区、安装4096；最大512/区、安装16384，终态/过期已无活动依赖者不占有效名额，但持久材料仍计空间、不删证据。候选900s不变。
- 采用64KiB流块，不ReadAll对象。最多63普通operation的直接流缓冲约3.94MiB，不等于进程总内存保证；64MiB最大对象仍可流式验证，256MiB一版最多分步读64对象，不把它塞JSON。标题/正文/名称继续严格小值；JSON请求仍1MiB，M2完整版本/历史metadata页响应1MiB，历史default20/max50；旧001限制不改。较大值只是可用的首个有限工程profile，不称用户调研/性能实测得出的最佳值。
- 磁盘安全预留默认256MiB，低于此禁止新非正式负载分配；它不是预分配或保证剩余空间、不是unknown提交成功保证，控制写/Flush仍可能真实失败。G204核心须证明逻辑计费与有限控制证据余量；完整SQL/NTFS物理上界及真实盘满按本轮决议deferred，不因测量样本夸称磁盘安全，也不因缺VHDX阻断核心开发。

### 单一持久预算归属

安装schema2存一个总额与每区**已承诺分配**，sum(字节分配)＋安装增量元数据的真实保留/unknown预留＋有限控制证据预留≤总额；安装共享账/审计不能藏在各区额度之外无限增长。控制证据预留拟默认16MiB/最大64MiB，受控逻辑计费增长由G204核心验证，通用物理写增长界deferred，不等于磁盘写成功保证；同一WorkspaceAllocation另存candidateSlots，sum(candidateSlots)≤安装有效候选上限，每区有效占用≤本区已承诺slots。新建默认分配128 slots，可在受支持区最大512/安装最大16384内按profile与CAS调整；不是每个目录独立获得一份安装4096名额。关闭区仍占两类分配，不按当前打开区归零。区DB记录预留/真实保留与有效候选依赖，不能超过其安装分配；由同一容量owner在本区队列准入校验。跨库不做每操作双扣：安装先给字节/名额有限分区，本区仅在分区内消耗，原key不重预留。终态退的是区内有效占用，不自动返还安装已承诺slots；回收/调小承诺须closed/物理排空/fresh/CAS，unknown依赖仍占名额。

每次分配/调额是安装原key操作，带预算revision/CAS。新建先在安装事务持久预留该workspace分配，才触碰新目录；确定未触碰、无副作用的失败可按明确终态释放**分配承诺**，保留原意图/输入防重放；有残留/unknown则仍占。不能用删文件、关区或TTL退还真实保留。

调安装总额不得低于全部已承诺分配＋安装增量元数据保留/unknown预留＋有限控制证据预留；调某区分配/产品限制需要其已关闭、物理排空、fresh可信计费视图（共享预算unknown禁止调额），不得低于实际保留＋未结束/unknown预留或破坏已依赖对象/候选。配置由安装唯一事实拥有，区DB不再存一份可竞争额度；关闭条件与安装队列防止调额/新准入穿越。失败/unknown按原key调查，不跨库猜回滚。不同物理文件的原生分配、DB增长与账面payload不冒称逐字节相等；按计费单位保守预留，fresh检查发现未解释物理项则保留/拒新分配，不扫描提升/删除。

计费包含对象意图/负载、候选/原key记录、投影含失败残留及预算/审计所需元数据；不能只算对象内容。每次写前按可计算逻辑模型预留受控记录/负载增长与固定证据开销，结束后只释放有正面证据的**未使用预留**，保留已计费字节及unknown预留。G204核心不得退化纯payload；SQLite页/journal/temp/NTFS共享元数据通用物理上界及真实盘满deferred至发布/相关声明前，不把未经验证的8GiB配置说成物理磁盘硬配额。已有001区仍只沿原运行容量，不能在本片伪称已被新持久字节预算完整覆盖。

### 满额与恢复

额度满拒新分配，不把历史记录数作为终身操作次数。原key调查/close借原分配；管理使用安装控制reserve及独立预留的维护证据余量，不能将“有控制槽”当“磁盘可写”。实际无空间时如实unknown/拒绝，不谎报可恢复。没有新分配的只读也受运行capacity/当前auth/完整性。

增加真实磁盘空间后，operator可显式提高有限总额/区分配，再恢复新业务；达到支持硬最大或无法提供安全余量则报告需后续批准profile/维护能力，不能换安装/重启/迁移冒充恢复。正式历史永久保留＋无GC必然可能最终写满，本片不承诺无限保存。G204验证授权/CAS并发/原key/重启不双计、有效名额与存储分离、A满B份额、总量、核心逻辑边界、unknown不误退及管理/调查/关闭仍受真实证据约束；真实原生盘满和通用物理峰值界另列deferred发布验收。

## R5 · HTTP、历史及投影接缝

- [HTTP主链](<../../internal/transport/http/server.go#L240-L289>)先鉴权/预留，再JSON读；binary路由从同一链显式分支，不扩大全局JSON限额。[request claim](<../../internal/transport/http/capacity.go#L33-L59>)覆盖实际响应Flush，只有原operation调查可借原分配。
- 新cursor绑定installation/tenant/workspace/principal/resource、固定upperVersion与lastVersion；[旧游标](<../../internal/workspace/records.go#L20-L41>)绑定不足，不直接复用。
- 对象只能经当前授权resource/version/attachment关联解析，全校验后按64KiB块重鉴权交付；撤权停止后续字节，不承诺撤回已发字节。
- 投影只在正式confirmed后同一owner下独立生成：opaque generation、CREATE_NEW、不覆盖任何旧/未知文件，manifest不复制附件。失败/额度不足仍同receipt＋独立failed/notGenerated；显式再生成指定正式版本、用新operation key，不调用AdmitSave。没有latest可变文件/外部Apply。

## R6 · 真正物理IO观测是阻断门

- [既有close](<../../internal/workspace/close.go#L58-L70>)及[精确close调查](<../../internal/workspace/investigation_reservation.go#L29-L47>)保留。对象/投影句柄、回调、原生调用、流发送实际join后才关DB/pins，最后writer lease。
- SC-007要求发布/校验/投影各真实未结束物理IO×取消/超时/断连9例。仅hold Go回调、等待器或已完成IO后的marker不合格；001 SQLite VFS不能替代直接对象IO。
- G203先验证本机文件/oplock等受控夹具能否观测真实pending/未返回及真实完成；不装驱动/改策略，不把候选手段称证明。记录原native调用、file ID、PID/birth、内核pending/完成证据与释放点，普通生产路径正控。无法可靠构造则门unverified并停止依赖，不降低SC-007。
- 不设close超时强解锁、不为IO/auth/rename加透明重试；保留001 native233/Unauthorized/rename AccessDenied历史，有限green不是RCA。

## R7 · T001–T005当前实验记录（2026-10-21，partial）
## 03:11历史停止点（已由后续R8局部补证推进）
## R8 · 部分物理写与独立投影末端收口（2026-10-21，局部技术完成）
## R9 · T006隔离逻辑承诺与有限物理样本（2026-10-21，partial；G204仍未通过）
## R10 · 本轮仅部分写与投影pending夹具（2026-10-21，限定复验完成）
## R11 · 恢复G204非卷实验（2026-10-21，partial；不签后续门）
## R12 · 区内候选与既有Store共享围栏组件（2026-10-21，partial）
## R13 · 预算聚合查询去除无用排序（2026-10-21，partial）
## R14 · 真实预算事务物理检查点（2026-10-21，partial）
## 分阶段决议前停止线（历史保留，已由R15取代）
## R15 · 按用户批准分阶段验收并继续核心开发（2026-10-21）
## R16 · 核心逻辑门与具体端口签收（2026-10-21，固定profile局部技术完成）
## R17 · T008双profile/genesis与实际schema校验（2026-10-21 19:25局部截面，partial）
## R18 · T008真实Store新安装schema2与M1回归（2026-10-21，partial）
## R19 · T008生产位置升级SQL与Store维护组件（2026-10-21 22:03固定截面，partial）
## R20 · T008公开安装维护绑定与原kind查询（2026-10-21 23:37固定截面，partial）
## R21 · 已知升级完整Host链与真实中断失败（2026-10-22，partial / 中断恢复failed）
## R22 · 显式冷恢复的初次评审方案（历史设计快照；后续实施见R23）
## R23 · 冷恢复前置组件57轮快照（2026-10-22，implemented 前置 / partial 恢复；后续见R24）
## R24 · 有限原生副本到完整只读事实证明（2026-10-22，implemented 组件 / partial 恢复）
## R25 · cold收尾机制的合成实测与原设计约束冲突（2026-10-22，implemented 实验 / 历史待决，后续批准与实现见R26）
### R25 后续用户决议（2026-10-22 08:04+08，批准边界 / 尚未签实现）
## R26 · 已批准窄维护事务的生产SQL组件（2026-10-22，implemented SQL组件 / partial 恢复）
## R27 · 私有副本精确回收、原生身份隔离与交接候选（2026-10-22，implemented 组件 / partial 恢复）
## R28 · 原生调用者受限投影与连接专属VFS关闭证明技术门（2026-10-22，implemented 窄组件 / partial 恢复）
## R29 · 冻结转写组件与隔离SQLite同值事务交接门（2026-10-22，implemented 窄组件 / partial 恢复）
## R30 · 生产连接VFS与既有Finalizer组合（2026-10-22，implemented 组件 / partial 恢复）
## R31 · 原owner预检、原生权限预览与scratch实际收尾（2026-10-22，implemented 组件 / partial 恢复）
## R32 · 单次确认至原库fresh与真实确认链故障（2026-10-22，implemented 组件 / partial 恢复）
## R33 · 显式维护命令与最小独立Host冷恢复闭环（2026-10-22，implemented / partial T008）
## R34 · 新维护事务自身中断、原库fresh闭环与T008局部收口（implemented / fixed-profile verified，2026-10-22）
## R35 · T009安装总量SQL切片与T010物理端口局部复验（implemented / partial T009，2026-10-22）
## R36 · T009既有Store的总量预览/确认服务切片（implemented / partial，2026-10-22）
## R37 · T009冻结HTTP总量预算与类型化原key调查（implemented / partial，2026-10-22）
## R38 · T009预算事务原生unknown与实际冷开原key调查（implemented / partial，2026-10-22）
## R39 · 同一预算CAS的新UUID静态bytes/slots预分配（implemented / partial，2026-10-22）
## R40 · M2保留事实的同一只读快照与原物理冻结复用（implemented / partial，2026-10-22）
## R41 · 同一关闭生命周期与连续原生source下的既有M2分配CAS（implemented / partial，2026-10-23）
## R42 · 原CommitGate调用者事务内的区内预留与保守结算基础（implemented / partial，2026-10-23）
## R43 · 当前workspace writer的目标安装分配投影（implemented / partial，2026-10-23）
## R44 · 原Gate同一事务的资源业务key与持久hold绑定（implemented / partial，2026-10-23）
## R45 · 无旧分配的有限profile同一认证CAS（implemented / partial，2026-10-23）
## R46 · 原CommitGate拥有事务的对象业务键与hold绑定（implemented / partial，2026-10-23）
## R47 · 当前native写入者的原OpenOwner与accepted持久hold适配（implemented / partial，2026-10-23）
## R48 · 有效候选名额与磁盘条件最小补缺，T009基础按原任务图收口（implemented / bounded，2026-10-23）
## R49 · T011原Gate事务传输协议与正向物理结束后结算（implemented / partial，2026-10-23）
## R50 · 原OpenOwner真实对象传输、一次性M2物理布局与冷开调查围栏（implemented，T011范围完成）
## R51 · 原Gate完整资源candidate SQL、冻结集合协议与保留依赖（implemented，T012局部）
## R52 · 原OpenOwner完整对象冻结预览与M2旧文本保护（implemented，T012范围完成）
## R53 · 原Gate完整资源正式提交SQL、原key及cold证据（implemented / partial）
## R54 · 原OpenOwner完整原生正式保存、并发与物理元数据边界（implemented / partial，历史快照；当前见R55）
## R55 · 原资源首次正向排空、fresh原键调查与精确hold收尾（implemented；T013任务范围完成）
## R56 · 原HTTP请求allocation上的资源写最小链与严格边界缺口（implemented/partial；本轮历史快照，辅助查询后续由R57补齐；T014仍未完成）
## R57 · object-put原键只读投影及pending对象拒绝边界（implemented/partial；本轮历史快照，T014后由R58完成）
## R58 · 原Host原始全帧观察及旧文本/202投影收尾（implemented；T014任务范围完成）
## R59 · 所选完整资源current/exact与全部原生对象读取（implemented / partial T015历史切片；后续metadata见R60，仍非下载流）
## R60 · 原Owner metadata keyset页、固定upper与认证cursor（implemented / partial T015历史切片；受控流见R61，仍非HTTP）
## R61 · 正式关系派生的所选附件原Owner受控流（implemented / 历史partial T015；当时非HTTP网络交付）
## R62 · 原HTTP/Host正式资源读、metadata页与逐块鉴权交付（implemented / T015按原任务范围完成；后续增量见R63）
## R63 · 显式正式version的原Gate独立投影generation（implemented / partial；当时尚未接原生，后续见R64）
## R64 · 原生独立投影generation与已知完成的原键交付（implemented / partial历史切片；后续增量见R65）
## R65 · 正向已知结束的目的地冲突与精确失败health（implemented / partial；历史切片，后续postcommit见R66）
## R66 · 新正式提交后的同原owner独立投影（implemented / partial；历史切片，后续HTTP显式入口见R67）
## R67 · HTTP明确正式version的独立投影再生成（implemented / partial；历史切片，后续原键辅助查询见R68）
## R68 · 原projection operation完整只读查询与no-cleanup物理轴（implemented / partial；T016尚未完成）
## R69 · 架构方案记录与原physical writer保行为首片（implemented / 局部验证；T016仍partial）
## R70 · 当前正式version投影文件health与已知结束后的观测降级（implemented / T016工程完成；独立Host验收未签）
## R71 · 顺序整改与上传source异常退出的原owner保留（implemented / T017首片；完整002未验）
## R72 · M2原owner的source-hold关闭组合与精确HTTP补测（局部验证 / 非SC007与独立Host）
## R73 · 原生附件/health pending的关闭排空与stream/postcommit组合（局部验证 / T017仍partial）
## R74 · 原线程真实取消的实际join与对象/投影首次native Close故障（局部验证 / T017仍partial）
## R75 · FR-025本区逻辑预算只读链（implemented / V212局部验证，不代签V206）
## R76 · 原安装操作的真实首次leaf Close故障（implemented / T017局部验证，非独立Host）
## R77 · 原投影generation与health的真实首次Close故障（implemented / T017局部验证，非pending或独立Host）
## R78 · 原发布及显式generation最终冻结的真实pending与已知join（implemented / T017局部验证）
## R79 · 正式SAVE确认后自动postcommit最终冻结的真实pending与原Close（implemented / T017局部验证）
## R80 · 同一Frozen的实际Validate元数据故障机制（implemented / 平台局部验证）
## R81 · 三类原owner的真实Validate元数据故障组合（implemented / T017工程收口，非完整Host验收）
## R82 · health原全hash后真实撤权、自然过期与取消（implemented / T018局部，非整项完成）
## R83 · binary首Write后的请求取消、交付错误与短写（implemented / T018局部）
## R84 · 实际安装FSYNC unknown对原已打开非空M2的共享围栏（implemented / T018局部）
## R85 · 公开当前DB权限、原key主体及安装角色分离（implemented / T018局部）
## R86 · binary首块后的真实会话自然过期（implemented / T018局部）
## R87 · 真实安装FSYNC unknown到原HTTP安装scope封套（implemented / T018局部）
## R88 · 同一安装内真实M2 A/B公开关系拒绝与T018工程收口（implemented / 非独立Host验收）
## R89 · 公开M2创建与同一原意图的持久分配（implemented / T019首片，非完整Host验收）
## R90 · 普通产品三进程的M1/M2兼容与closed登记/移动（局部验证 / T019仍partial）
## R91 · 当前context与可信open/create的精确版本投影（implemented / 局部验证，T019仍partial）
## R92 · 实际schema1、不可用closed源及当前普通产品版本字段（局部验证 / T019仍partial）
## R93 · 非空M2原生拒绝矩阵与T019工程收口（implemented / 非完整002验收）
## R94 · 冻结消费者的独立普通Host对象字节正控载体（implemented / T020、V201 partial）
## R95 · 普通Host坏引用拒绝与原SAVE显式调查（implemented / T020、V201 partial）
## R96 · 真实短网络上传与可交付的unready原key（implemented / T020、V201 partial）
## R97 · 实际默认/最大产品容量及原创建参数传递（implemented / T020、V201完成）
## R98 · 普通Host历史分页、同活主体与旧版损坏隔离（implemented / T021、V202完成）
## R99 · 普通Host十轮并发、原key与应用未取得回执（implemented / T022、V203 partial）
## R100 · 真实M2准入/正式链逐次FSYNC未知与普通Host原key恢复（implemented / T022、V203完成）
## R101 · 普通Host投影缺失/陈旧/坏候选与指定旧版再生（implemented / T023、V204 partial）
## R102 · 原随机generation的实际CREATE_NEW目标碰撞（implemented / T023、V204 partial）
## R103 · 原manifest真实WriteFile 33与unknown保留（implemented / T023原任务范围完成）
## R104 · 正式附件verify真实pending的取消/超时/断连三例（implemented / T024、V205 partial）
## R105 · 原generation final-freeze的真实projection pending三例（implemented / T024、V205 partial）
## R106 · 原对象publication真实pending三例与原key正式引用（implemented / T024物理九组合完成，安全部分仍待）
## R107 · 独立M2全route安装授权unknown、before-body与原安装key调查（implemented / T024安全局部）
## R108 · 普通Host真实A-only、grant_version失效与自然expiry（implemented / T024普通安全补片，foreign关系仍待）
## R109 · 普通Host有当前B权限后的foreign关系与原候选保留（implemented / 原T024、V205范围完成）
## R110 · 普通Host预算CAS竞争、非空区fresh调额与冷开原key（implemented / T025、V206 partial）
## R111 · 持久slots安装全承诺、本区候选与保留空间分离（implemented / T025、V206 partial）
## R112 · 原预算安装writer真实FSYNC 1034、原ref保留与fresh完整old（implemented / T025、V206 partial）
## R113 · 非空区真实retained floor与安装逻辑bytes满额（implemented / T025、V206 partial）
## R114 · 普通M2运行准入31/63与原control32/64、依赖不退款（implemented / T025原任务范围完成）
## R115 · 同一普通Host显式安装升级、原M1与新M2两版（implemented / T026、V207 partial）
## R116 · 原安装升级真实FSYNC unknown与当前DB诊断门（implemented / T026仍partial）
## R117 · 原中断journal严格显式恢复与T026收口（implemented / V207）
## R118 · 真实M2第二进程排他与恢复后才新写（implemented / V208）
## R119 · 当前全输入契约、bytes、normal/tag与同批001真实回归（implemented / T028；当时T029尚待，最终见R120）

原 research.md R7–R119：T001–T028 历次实施截面与逐轮实验记录（2026-10-21 至 10-24）。结论已由 R120（原 T029 最终覆盖及 002 核心工程结论）收口，最新补验见 R121–R127；正文整体归档，各 R 小节原始证据与失败保留。

[迁移正文](<archive.md#research-r7-r119-implementation-snapshots>)。

## R120 · 原T029最终覆盖及002核心工程结论（implemented；发布未就绪）

- **只做原任务，不造第二规划/验收**：依T028已验，A在原[plan §6.2](<plan.md#62-t029v209-核心工程最终汇总implemented发布未就绪>)汇总六US、26FR逐项和13SC已批准核心范围、V201–V209/原T020–T029、实际命令/输入/镜像/原进程与限制。当前唯一状态仍在[tasks](<tasks.md#当前状态>)，README只加该汇总入口，未复制独立current进度。修正plan旧“均待运行”、tasks Verification旧“V201–V209尚未执行”为历史义务模板/当前证据指向，旧R116冷开失败、各partial轮次、三个392失效尝试全部保留，不重写为成功。
- **当前基线而非回忆签收**：先只读核[392已通过交接](<../../.data/logs/002-validation/final-handoff-392-current-results.json>)的core二十exit0、同批四镜像、21父case零SKIP/真TTL、mod verify及391源桥SHA。当前普通产品仍`C7E9EEBAF312004AFA2443F3BDE49F3642865516EAC82CAC3A99BB9ECA302C83`无探针；诊断和两TEST helper分别定位。392是运行时冻结基线；此后仅plan/research/tasks/README四文档收口，不能把README变化后现树称为392当时Mismatch=[]。新[393最终只读核对](<../../.data/logs/002-validation/final-summary-393-current-results.json>)从原392输入重算非文档root/C字节和路径集合、四镜像/原报告与log指纹、R94–R119成功入口、本地链接及26FR/13SC/36任务；旧392原JSON/hash不改，也未再次运行Go/业务。唯一新artifact是ignored检查器/结果，不提交机器/缓存/凭据。
- **独立复核和证据层次**：C只读检查原spec/plan/tasks/research及成功392/391/390记录，无脚本/测试/写入/网络或代签运行；确认六US/26FR/13SC核心映射和原影响复用链可闭合，提出三处最小文案修正均纳入：失效未执行句、retained full与runtime full两轴、Doc4增量边界。包内条件SKIP不当独立业务，R119不是新重跑全部V201–V208；R94–R118各full/related及允许delta/报告SHA保留。原命令/Exit/时间/原key/OS PID-birth-image/FileID/first-end只从各真实报告与私有process日志引用，C审阅或393静态核对不当新的业务通过。
- **不夸大unknown、容量或结束**：R113逻辑保留bytes/metadata满仍原key/close/有限管理；R114 ordinary A31/global63时适用HTTP也429，control总32/64仅内部组件，未新增公开逃生。R96短上传/R103 Write33及R100/R107/R112/R116精确异常收集不算原IO/Store first-end；R104–R106九成功pending真正join/新epoch不倒签R103。预算Host fault三次实际whole-old/no-key，new为已知control/原Store组件；升级fault1 old、control0 new及R117真实journal严格恢复分别列出，未观测unresolved不补签/不强加三态笛卡尔。缺key单独从不证明安全重试，原业务不重放。
- **结论与下一实际依赖**：原002全部T001–T036在既定核心范围工程完成，fixed Windows amd64/本地NTFS/Go1.27.2/SQLite3.53.4+固定compat、合成数据结论可追溯；不等于最终用户业务验收、发包、旧Host退役、真实迁移、003产品已完成或跨平台支持。race固定CGO0 skipped；真实原生ENOSPC、完整SQLite页/journal/temp/NTFS共享元数据峰值上界及盘满控制写仍deferred，须发布/相关物理支持声明前在另有授权的有界专用环境实测，不准备VHDX/填宿主盘/改ACL策略。002当前基线可交下一003 T006重新核当前T002–T005可行性与唯一共享窗口，按原批准任务单owner串行接线/受影响002回归；不把旧隔离T001–005当生产已过，不写未授权Workbench外仓。不下载、跨仓写、提交/push/发布。

<a id="r121-runtime-recovery-first-slice"></a>

## R121 · 2026-11-04运行满槽原key GET首片（implemented-partial，完整V206未闭）

- **本次delta与原失败**：沿[原plan收敛段](<plan.md#runtime-recovery-convergence-20261104>)和原T020/T025/T029，仅改原HTTP容量入口、installation/workspace调查接缝与request claim限制，新增两文件回归；不改容量、业务规格、数据库、公开API或原关闭/预算写入。先在真实31A＋31B＋1installation慢body仍持有时运行公开create安装原key及workspace save原key GET，原实现均429而期望200；[原red](<../../.data/logs/002-validation/recovery-convergence-20261104/red-normal.jsonl>)exit1保留，不是放宽断言求绿。
- **同owner最小修复与实际证明**：先借精确原allocation，其次ordinary，只有无body的既有两GET容量不足才借同OperationCapacity原控制余位，受精确key／queue／namespace及唯一HTTP claim约束。Retain不能去限制，普通RetainOperation、POST／reconcile、普通GET、带body查询不因fallback变成新业务。真实full正控保唯一原receipt；explicit operator可查、别actor reader403，错区／缺key拒绝；失败Flush实际未返回时第64位仍占用，另一调查429，Flush真实返回后才再查询200，期间原63慢body未先释放。组件另核安装64／区32硬界、原ordinary63／31不变、跨安装／用途／撤权／drainWaiting及retained实际尾不早退。
- **必须保留的管理限制**：原budget-adjust及upgrade-installation GET仍经typed getter→schemaWorkLocked→RetainOperation而拒受限context；[实际排除用例](<../../.data/logs/002-validation/recovery-convergence-20261104/exclusion-normal-r2.jsonl>)在63个body保持时分别得到409 RECOVERY_REQUIRED，每次交付后create原key仍200，证明余位未泄漏，不是管理恢复通过。只读复核发现：若简单Retain reserved读引用，ErrUnknown可能将第64位保留到Store.Close，而workspace drain需运行位、Store又先受live handles阻断；本轮不实施该扩张、不假释放unknown。binding／close metadata原查询仅静态复核，本轮actual不推广到所有kind或首close。
- **验证差集及复用**：[结果索引](<../../.data/logs/002-validation/recovery-convergence-20261104/checks-summary.json>)记录正常13父回归＋1独立管理排除父、真实aboard_acceptance标签14父均pass/零skip，三个受影响包两种vet均0；先前误用aboard_validation的运行保留为辅助，不计真实tag覆盖。管理排除夹具首次编译因httpFixture指针/值不符而exit1，未跑产品；仅改夹具类型后同父通过，原失败保留。新增排除父时四产品文件和原13父定义未改，故复用normal13，不因添加独立测试机械重跑；真实tag覆盖新增父。原关闭元数据、未知save调查、真实慢body、失败Flush、panic及当前actor/operator原父同批复验。当前六个实际改动输入的[窄指纹](<../../.data/logs/002-validation/recovery-convergence-20261104/final-inputs.sha256>)只识别本轮改动，不冒全仓或历史冻结输入。
- **003／其余证据与未闭门**：未改003 bridge/native/journal/CLI或005业务；本次新增可达分支仅HTTP ordinary满额后的受限GET，既有非满额路径及原安全围栏保留，003原ordinary-Web已验切片按其原输入/环境复用，不签新满槽客户端组合或真实browser/React。SQL持久预算、对象冻结及Provider不受本次delta影响，不重跑。首close／必要管理、完整full→原key→close→drained／B守恒／冷重开仍是原T025/V206剩余；JSON响应边界仍unmapped，发布与最终用户验收未签。本段是原证据owner，当前摘要只在[tasks差集](<tasks.md#coverage-gaps-20261101>)引用，原R114/R120及checkbox历史保留。

<a id="r122-runtime-first-close"></a>

## R122 · 2026-11-04满槽首close同allocation接续（implemented-partial，管理及完整V206仍未闭）

- **本次delta与首失败**：沿[原plan条6](<plan.md#runtime-recovery-convergence-20261104>)和原T020/T025/T029，在原GET首片之上只增加有界close-only请求用途、原CloseWorkspace到finishClose的私有同allocation交接，以及DrainOpen用途拒绝。真实31A＋31B＋1installation慢HTTP body保持占用时，[原red](<../../.data/logs/002-validation/recovery-convergence-20261104/close-red-normal.jsonl>)首close返回429而要求200/202，exit1；[同父green](<../../.data/logs/002-validation/recovery-convergence-20261104/close-green-normal.jsonl>)通过。未改32/64、ordinary31/63、公开DTO、SQL、池或原Host读写超时，不提前预读未计数body。
- **原owner与用途围栏**：ordinary失败后只原close POST的已知正CL／原JSON请求界、无TE/CE、单JSON类型可占原控制余位；完整字段、当前身份／权限、epoch／key验证后，才由原CloseWorkspace将同allocation的一份私有ref交原异步close。原claim及Retain不能取得另一HTTP claim、普通工作、调查、跨queue命令或直接DrainOpen；复制物理ref也不成为新命令。只读复核和主owner均定位到旧DrainOpen会直接进入资源Close的内部绕用途路径，已在原入口拒绝，并以专用反例复验；这是内部用途缺口，不夸大为已证公开HTTP漏洞。
- **实际闭环及尾部证据**：真实63个普通body不先释放即可首close→公开原key committed/drained；普通请求及B新预览仍429，随后实际body退出／handler join后，B原epoch/revision不变、A同进程重开新epoch。组件反例证明原资源Close阻塞时，即使HTTP ref释放也仍占原64th且不报closed，实际Close返回后才退。另一真实HTTP反例证Expect100后的慢close body占住同64th、第二close／原keyGET仍429；写入非法body并实际handler退出才还额。CL／TE／CE／重复或非JSON类型均不取得恢复位，错误epoch不截止工作区。原close已实际结束但失败Flush仍阻塞时，原余位仍占；Flush真正返回后原key仍committed/drained，不能把交付失败改写为业务失败。
- **normal/tag差集及可复用范围**：[结果索引](<../../.data/logs/002-validation/recovery-convergence-20261104/close-checks-summary.json>)与[九个受影响输入](<../../.data/logs/002-validation/recovery-convergence-20261104/close-final-inputs.sha256>)保留全部命令／失败／限制。normal21父回归＋独立请求体/交付1父＋原后置close两父均通过，真实aboard_acceptance相同24父通过、零skip；三个受影响包normal/tag vet均0。之后只在专用用途测试加跨queue断言，同一父normal/tag各补跑通过，其余产品及父定义未变，不机械重跑24父。原direct／ordinary close、accepted save／队列截止／新代次，以及派生callback unknown/panic/goexit保原owner分支已按影响复验；这些旧分支不冒新close-only/native失败注入组合。一次输出重定向误指不存在的.data/log目录，Go未启动、仅gofmt完成，改回既有ignored日志目录后运行；不重签旧失败、不改等待／容量／断言。
- **原证据复用及未闭门**：未改003 bridge/native/journal/CLI或005业务；非满额的原Web组合走原ordinary且无close-only用途，已有已验切片按对应输入／分支复用，不签满槽Web组合或真实browser/React。SQL持久预算、对象冻结、Provider不受本delta影响，不重跑。预算／upgrade查询的额外Retain及unknown占最后位阻断排空仍待设计闭环；不能直接放宽Retain或通过超时／第二次Close洗白unknown。独立冷进程的完整资源／receipt／对象守恒组合、全部native故障注入、饱和HTTP慢body读超时及JSON响应满额/+1均未由本片代签；原T025/V206仍partial，当前进度只由[tasks差集](<tasks.md#coverage-gaps-20261101>)维护。

<a id="r123-existing-response-decoder-bound"></a>

## R123 · 2026-11-04既有响应解码64MiB／+1字节（partial，非HTTP最大语义输出验收）

- **依据与最小delta**：原T020/V201、T029/V209及[plan条7](<plan.md#runtime-recovery-convergence-20261104>)只补既有约束的验证。[strict schema角色及字节界](<../../internal/protocol/strict.go#L166-L187>)原本即请求1MiB、响应解码64MiB；没有更改产品限制、字段、生成契约或SQL。SC-009不能由请求413推导响应边界。
- **正反例**：[新增测试](<../../internal/protocol/response_test.go>)以同一合法RecordList在root对象内部填充JSON空白，得到精确67108864／67108865字节。前者经ValidateJSON与生成DTO解码成功、值守恒；后者仍是合法JSON却被两个解码入口拒绝。内部空白避免encoding/json裁剪外部空白后误测；原合法完整diff／record-list超过请求界仍接受、request-only保护仍拒超界。
- **实际结果与复用**：[结果及命令索引](<../../.data/logs/002-validation/recovery-convergence-20261104/response-checks-summary.json>)、[normal](<../../.data/logs/002-validation/recovery-convergence-20261104/response-normal.jsonl>)和[真实acceptance-tag](<../../.data/logs/002-validation/recovery-convergence-20261104/response-acceptance.jsonl>)各2父／5子通过、零skip。三个参与输入的[窄指纹](<../../.data/logs/002-validation/recovery-convergence-20261104/response-inputs.sha256>)在运行后全相等；gofmt空／局部diff检查0。仅新增测试，R121/R122的业务、HTTP与资源输入未由此delta改变，复用对应有效证据，不机械重跑满槽或真实Provider。
- **未闭部分**：这只证明现有decoder的表示字节界，不是生产HTTP能输出最大语义响应、M2字段／分页边界、完整V201/V209或SC-009通过；这些仍待原任务定位或相称验证。管理恢复、完整资源／receipt／对象冷进程组合和003真实browser／React不受此局部绿覆盖。

<a id="r124-management-early-close-counterexample"></a>

## R124 · 2026-11-04管理unknown提前关闭DB候选的只读反证（非产品修复）

- **问题与候选**：budget／upgrade管理GET若直接Retain最后控制位，SQL读rollback失败可保留unknown工作ref。曾考虑同Store／s.mu内仅一次Database.Close已知成功后释放该SQL工作ref，持久unknown／授权fence／pins／lease保留，以帮助workspace排空。本轮只读核查，未改管理、退出或容量源码。
- **能证明什么**：[原rollback](<../../internal/storage/sqlite/installation_upgrade.go#L77-L80>)失败确实可能ErrUnknown；[原Handle.Close](<../../internal/storage/sqlite/profile.go#L74-L88>)是单次且结果sticky，只有nil才证明本地SQL尾结束，不能将持久结果变known。工作ref释放后若HTTP仍在实际Flush，原allocation仍计数；交付尾也完成才可能腾位。可信[BeginShutdownWorkspaces](<../../internal/installation/workspace_close.go#L41-L60>)不经auth，取得原turn后可排workspace；公开close仍要求当前权，不能混为一条路径。
- **确定反例及决定**：即使workspace全排空、HTTP尾全返回且DB.Close为nil，[CheckShutdownReady](<../../internal/installation/shutdown.go#L15-L27>)仍对authUncertain或db=nil无条件Pending，[Runtime退出顺序](<../../internal/host/runtime_windows.go#L199-L258>)到不了最终Store.Close／stopped。db=nil还会被[readyLocked](<../../internal/installation/auth.go#L90-L98>)优先判unauthorized，而不是保留的authorization-unknown。故候选只能解释可能的本地槽释放，不能证明Host完整退出；本轮拒绝把它实施为full恢复，不清fence／不二次Close洗白／不放宽通用Retain。
- **下一可判别问题**：沿原Store／Runtime区分本地物理known-ended、持久unknown及退出结果，先核就绪门、最终Close、授权错误和pins／lease生命周期的最小契约，再设计真实闭环；原[shared native unknown负例](<../../internal/installation/retention_shared_unknown_gate_windows_test.go>)仍保留。只读复核不是actual，新read权或新恢复owner均未获授予；进度仍只见原tasks。

<a id="r125-management-exact-key-read"></a>

## R125 · 2026-11-04精确管理原key读取收敛（implemented-partial，非完整V206）

- **事实反馈与历史适用范围**：上方R124对提前DB.Close不能保证完整Host退出的反证仍有效，但其“下一问题”是当时的调查方向，不是新产品前置。重新核FR-018/019/020/025、SC-009及宪章unknown／实际尾规则，未发现“管理read rollback未知后同Host必须干净退出”的无条件批准承诺。故本轮不造退出恢复平台，不改Store／Runtime、不提前DB.Close；只按[原plan条9](<plan.md#runtime-recovery-convergence-20261104>)修正常、可信状态下的两个精确管理原key GET。独立只读复核同意该边界并给出下方限制，不代替actual。
- **最小产品delta**：[原容量接缝](<../../internal/workspace/investigation_reservation.go>)新增RetainInstallationInvestigation，仅同capacity／安装kind2／精确key／queue=nil的受限调查可保留工作引用，不复制HTTP claim；普通context仍受原ordinary规则。[schema getter](<../../internal/installation/schema_upgrade.go>)和[budget getter](<../../internal/installation/retention_budget.go>)在原s.mu／当前权／DB及lease校验后用此窄接缝。通用schemaWorkLocked／RetainOperation、退出顺序、DTO、32／64与31／63均不变；正常工作引用结束后仍等HTTP实际交付尾，ErrUnknown仍保原ref／auth fence／Pending／pins／lease／cause。
- **最小反证与修复结果**：[完整检查索引](<../../.data/logs/002-validation/recovery-convergence-20261104/management-checks-summary.json>)保留首次夹具编译错误、真实两key各409 RECOVERY_REQUIRED的red、已达HTTP200但误把持久known写成committed的断言错误，以及两处旧“满额GET应429”的历史预期失败。后两既有用例按FR-025改为精确GET200并核原key／known结果，未删reconcile、无key预算snapshot的ordinary429负例，不以改期望掩盖新业务错误。当前normal覆盖22父（20未变父复用原运行，两失败父各修断言后单独重验），真实aboard_acceptance-tag一次22父全pass／0skip，三受影响包normal／tag vet均0。
- **实际范围与证据复用**：[HTTP回归](<../../internal/transport/http/recovery_capacity_windows_test.go>)保持63个真实慢body不释放，两管理kind读回原committed／drained／known；管理响应Flush真实阻塞且最后返回错误时仍占第64位，实际返回后才可再次原key读取。[引用组件](<../../internal/workspace/recovery_reservation_test.go>)证明派生ref保key／capacity／用途、不可变mutation／重复HTTP claim／复活，最后工作引用结束才还原位；这是引用计数证据，不冒充新native rollback故障。既有真实shared-unknown封锁负例同两种构建均通过；七个实际输入只见[窄指纹](<../../.data/logs/002-validation/recovery-convergence-20261104/management-final-inputs.sha256>)。未改原SQL事务、对象、003消费者及Provider，不机械重跑其无关actual；所有原失败日志保留。
- **限制与下一动作**：若63个不同区已返回的本地SAVE unknown各保一ordinary ref，再遇安装read rollback unknown保第64位，可信BeginShutdown的健康区排空仍可能等不到turn。此时原各区本就pending且实际资源／lease未结束；这证明新增容量等待，不证明全部物理尾已known，更不能据此清unknown／退额或许诺drained／stopped。该限制诚实保留，原共享依赖fence不削弱。无key预算snapshot满额恢复、完整资源／receipt／对象及独立冷进程V206组合、完整响应语义边界和003真实浏览器／React仍未闭，进度与下一动作仅由原tasks维护。

<a id="r126-budget-snapshot-read"></a>

## R126 — 2026-11-04无key预算snapshot恢复（原T020/T025/T029子范围）

- **假设与最小反证**：R125后原key管理已可达，但无body预算snapshot仍在ordinary63时prebody429；[本轮索引](<../../.data/logs/002-validation/recovery-convergence-20261104/snapshot-checks-summary.json>)保留snapshot-red-normal的真实429／want200和同父green，不把原拒绝现象当安全要求。沿[原plan条10](<plan.md#runtime-recovery-convergence-20261104>)只加独立snapshot用途，无假key、第二池、API、数据库或退出协议。
- **机制与实际观察**：[原用途及引用接缝](<../../internal/workspace/investigation_reservation.go>)使请求和只读工作引用共占原安装64th；[typed getter](<../../internal/installation/retention_budget.go>)保持当前operator／安装namespace／lease／DB检查。通用RetainOperation及schemaWorkLocked未放宽；snapshot不能变精确key、workspace、close、mutation或再领HTTP claim。组件验证最后工作ref才退；真实HTTP保持63慢body、预算内容守恒，Flush阻塞／最后失败时另一个snapshot仍429，实际返回后才恢复。旧snapshot429预期按FR-025改为200并核预算原值，reconcile／普通工作拒绝保持。
- **验证与限制**：normal和真实aboard_acceptance-tag各26父通过／0skip，两种三包vet均0；既有native shared-unknown负例及postcommit close尾同跑。ErrUnknown仍原ref／auth fence／cause／Pending，未要求同Host干净退出。独立只读复核未见具体缺陷，但不代actual；本轮没有另做第64位snapshot native rollback失败与全部撤权／lease组合。输入仅[本轮实际11文件](<../../.data/logs/002-validation/recovery-convergence-20261104/snapshot-final-inputs.sha256>)，未变SQL事务／对象／003消费者／Provider不机械重验。

<a id="r127-public-full-recovery-cold-combination"></a>

## R127 — 2026-11-04原V206公开满槽恢复与独立冷Host组合（normal/tag）

- **复用原闭环而非新增平台**：仅增强[原RuntimeOrdinaryFullAndActualReturn](<../../tests/acceptance/resource_runtime_windows_test.go>)，原32／64、31／63、deadline、真实body／socket／handler join、配额重占正控、安全负例及资源验证器保持。在63普通位原位持有时，合法预算snapshot与原SAVE key返回原预算／唯一receipt，原公开首close至drained；带body GET和新业务仍拒。不以先退一ordinary位替代满额恢复。
- **正式内容与生命周期**：有意close前原source字节inventory不变；close后A重开新epoch、B原epoch守恒，原完整版本／receipt／附件对象字节由同一验证器核对。原Host正常停止后独立新Host重新认证／open再读回；不把生命周期合法checkpoint文件字节变化当正式内容变化，也不省略任何对象字节断言。旧只检查prebody429／component_only是历史证据，不覆盖该后继actual。
- **normal/tag实际与证据边界**：[本轮索引](<../../.data/logs/002-validation/recovery-convergence-20261104/snapshot-checks-summary.json>)保留首次未配置独立EXE的skip（不算通过），随后分别构建明确normal／aboard_acceptance-tag Host，在对应构建运行同父各1pass／0skip。构建日志、完整JSON和[两二进制指纹](<../../.data/logs/002-validation/recovery-convergence-20261104/snapshot-host-binaries.sha256>)可识别输入；normal／tag实际分支相同，本次未触发tag专有故障即不冒称新unknown矩阵通过。这里只补原T025/V206满额恢复及完整内容／冷Host组合子门，不代表完整V206/V209、全部响应语义上界、003真实浏览器／React或发行／用户验收；当前剩余门与下一动作只由原tasks维护。





