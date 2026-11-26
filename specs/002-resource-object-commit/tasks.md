# Tasks: 002 完整资源版本、不可变对象与正式提交

## 当前状态

本节是002实现/验收进度的唯一摘要；授权只见[统一记录](<../../.specify/memory/authorization.md>)。更新：2026-11-08（文档收敛，未新增业务验证）；适用输入和复用范围以各原结果的源码/测试/产品指纹为界，不用当前字节重签旧证据。

[本地research](<research.md>)可读；旧“待入库/提交树缺失”表示Git交付限制，不是本地文件缺失。跨checkout/机器仍按[交付截面](<../../.specify/memory/authorization.md#docs-audit-remediation-20261101>)核输入，不能把本地可读当运行复验。

| 原任务 / 验收 | 已验子范围与原证据 | 未闭门 / 适用边界 |
| --- | --- | --- |
| T001–T017、T030–T033 | [R69–R81](<research.md#r69--架构方案记录与原physical-writer保行为首片implemented--局部验证t016仍partial>)工程实现及原owner真实Validate/pending组合已收口 | 局部SQL/pure/native/TCP各证各范围；独立Host见T023–T024，不以同进程Drain代替 |
| T034–T036 / V212 | [R75](<research.md#r75--fr-025本区逻辑预算只读链implemented--v212局部验证不代签v206>)公共预算只读链、保守计费及权限/unknown拒绝已验 | 不代签完整Host预算V206；unknown不清hold、不退款 |
| T018 | [R82–R88](<research.md#r82--health原全hash后真实撤权自然过期与取消implemented--t018局部非整项完成>)当前权限/流终止/真实共享unknown/安装角色与双区关系工程范围已收口 | known首次Close与unknown保留分轴；局部结果不代独立Host九组合，不新增单点WriteFile/Flush前置 |
| T019 | [R89–R93](<research.md#r89--公开m2创建与同一原意图的持久分配implemented--t019首片非完整host验收>)M2创建、可信投影、普通三进程链及坏/未来/外来源拒绝已验 | 非完整V207或002；当前支持矩阵不授权未知格式自动补种 |
| T020 / V201 | [R94–R97](<research.md#r94--冻结消费者的独立普通host对象字节正控载体implemented--t020v201-partial>)真实对象/附件/版payload默认、最大/+1及原字节/坏引用/短上传各三轮 | 请求边界不证明响应；SC-009语义最大输出仍unmapped，见下方差集 |
| T021 / V202 | [R98](<research.md#r98--普通host历史分页同活主体与旧版损坏隔离implemented--t021v202完成>)同活主体cursor正反、固定upper分页/追加、完整冷开及旧版损坏隔离已收口 | 坏源不修复；普通产品复用限原精确指纹，不代完整002 |
| T022 / V203 | [R99–R100](<research.md#r99--普通host十轮并发原key与应用未取得回执implemented--t022v203-partial>)十轮并发/原key/丢回执，以及真实原生FSYNC未知/新Host原key调查三轮已验 | formal持久receipt不等于物理已结束，unknown原root保留 |
| T023 / V204 | [R101–R103](<research.md#r101--普通host投影缺失陈旧坏候选与指定旧版再生implemented--t023v204-partial>)投影坏/缺失/陈旧、旧版再生、CREATE_NEW冲突及真实WriteFile33已验 | 原writer未first-end时不清理/退额；异常收集不是drain，不给旧故障分支倒签 |
| T024 / V205 | [R104–R109](<research.md#r104--正式附件verify真实pending的取消超时断连三例implemented--t024v205-partial>)独立Host三物理阶段×三交付九组合、实际join/first-end、新epoch/B业务及当前权/共享unknown已验 | 授权后foreign关系、同bytes本区正控/原candidate末尾确认及完整冷开各按原输入复用；非完整002 |
| T025 / V206 | **partial（覆盖口径）**：[R110–R114](<research.md#r110--普通host预算cas竞争非空区fresh调额与冷开原keyimplemented--t025v206-partial>)预算子范围有效；[R127](<research.md#r127-public-full-recovery-cold-combination>)已补普通槽仍满时的公开恢复及独立冷Host组合 | 不再称公开恢复全未闭合；该子范围不代完整V206/V209，原[x]保留为当时工程签收 |
| T026 / V207 | [R115–R117](<research.md#r115--同一普通host显式安装升级原m1与新m2两版implemented--t026v207-partial>)显式升级、真实FSYNC、中断strict cold及mixed/原内容守恒已验 | 原失败保留；complete-old后fresh不冒称硬断电保证 |
| T027 / V208 | [R118](<research.md#r118--真实m2第二进程排他与恢复后才新写implemented--v208>)普通M2真实第二进程连续/同时/known-idle三模式各十及原M1兼容已验 | 原pins/lease首次Close和child Wait后才新epoch；非硬断电 |
| T028 / V209回归 | [R119](<research.md#r119--当前全输入契约bytesnormaltag与同批001真实回归implemented--t028当时t029尚待最终见r120>)当前全输入normal/tag、契约/bytes与同批001真实900秒门已验 | 包内条件SKIP不代业务；race在固定CGO0下skipped |
| T029 / V209汇总 | **partial（汇总口径）**：[R120](<research.md#r120--原t029最终覆盖及002核心工程结论implemented发布未就绪>)既有核心工程结果保留，R121–R127补验子范围见差集 | 不据旧汇总签完整SC-009/V209或最终用户接受/发行 |

## 阅读任务与证据

原checkbox为工程责任主体，Owner/Depends on/US在任务行，原G/V及次数在下方Verification；依赖顺序与[plan设计入口](<plan.md#design-guide>)不变，不凭[P]越过依赖。各轮刺激、red/失败、精确输入与复用范围见research；已替代过程见[旧摘要](<archive.md#tasks-through-r70>)及[局部派单](<archive.md#tasks-r79-r91-handoffs>)，不作为当前进度。

<a id="coverage-gaps-20261101"></a>

### 2026-11-01 要求与证据差集（partial，非新业务验收）

- **原T025/V206公开恢复子范围已补验，整门不据此补签**：R114的A31/global63时prebody429仍保留为真实旧失败；[R121](<research.md#r121-runtime-recovery-first-slice>)/[R122](<research.md#r122-runtime-first-close>)补终态create/save原key与首close，[R125](<research.md#r125-management-exact-key-read>)补budget/upgrade精确原key，[R126](<research.md#r126-budget-snapshot-read>)补无key预算snapshot。[R127](<research.md#r127-public-full-recovery-cold-combination>)已在普通位未退时验证合法snapshot/原SAVE key/公开close至drained，随后A新epoch/B守恒、完整资源/receipt/对象及独立冷Host组合，normal/acceptance-tag均通过，不是先退一槽恢复。未改容量/Store/Runtime/通用Retain；unknown仍保ref/fence/Pending，不许诺该情形drained/stopped，不代未触发的新native故障或完整V206/V209。
- **原T020/V201、T029/V209响应边界仍partial**：[R123](<research.md#r123-existing-response-decoder-bound>)只证明现有decoder精确64MiB/+1及DTO正反例；实际生产HTTP语义最大输出、M2页/字段仍**unmapped**，不捏造HTTP上限，不以请求满额或decoder绿代签完整SC-009。旧“本次无业务重跑/响应全未验”不覆盖R121–R127真实增量。
- **剩余门与唯一下一动作**：按[原plan](<plan.md#runtime-recovery-convergence-20261104>)及[覆盖口径](<plan.md#coverage-calibration-20261101>)顺序复审较强产品承诺，明确批准覆盖后才改spec/原追踪；沿T020/T025/T029及V201/V206/V209只验实际delta并核normal/tag差异，不新增恢复平台、owner/池或任务号。有效保留空间、unknown不退额及物理尾证据按原输入复用；真实ENOSPC/完整物理峰值仍deferred，race CGO0 skipped，人验/发行未签。003真实浏览器/React、外仓Workbench接纳及旧Host退役另轴，授权只见统一记录，不提交/push/发布或擅写外仓。

A＝主会话/共享核心及集成；B＝独占对象原生适配器；C＝独立契约消费者/外部验收。Owner表示责任，不预先承诺另开agent/分支。下列代码路径是未来修改/新增位置，不表示文件已存在。每项实现须先写其受影响正反测试并保存有效red，再修复并复验；技术原型不当完整业务验收。

## Phase 1 · 核心技术可行性与接口冻结（物理发布子项另列deferred）

- [x] T001 [US1] 核对当前授权/locator/dirty输入、固定工具链SQLite兼容profile及合成root；在忽略`.data/logs/002-validation/`冻结源/依赖/SQL/工具/契约/实际exe指纹和每会话cache/tmp/pipe/端口隔离，保持001历史失败。 Owner: A. Depends on: none.
- [x] T002 [US1] 在`contracts/openapi.json`及生成的`internal/protocol/`增量冻结[契约设计](<contracts.md>)全部路由/判别式/状态/Location/limits；在`internal/digest/`、新`testdata/contracts/resource-vectors.json`与独立Python/Go消费者固定模型新域/expected bytes。原001 SQL/契约语义/字节夹具不改义；覆盖US1–6，先形成正反断言。 Owner: A（C提供独立消费者，由A集成）. Depends on: T001.
- [x] T003 [US6] 在`internal/storage/sqlite/`及`internal/installation/`的隔离真实实验/测试证明G201：固定安装1→2事务与原ledger/身份、当前operator、维护排空/排他、故障/进程中断/fresh三态；M1/M2工作区profile与创建意图不混淆，绝不先补旧表。失败停止安装及全部依赖。 Owner: A. Depends on: T002.
- [x] T004 [P] [US1] 在新`internal/platform/windows/object_windows.go`及相邻测试验证G202窄接口：Lease/opaque ID、CREATE_NEW/Flush错误/短写、同fileID冻结全hash、同长异字节、删换/硬链/reparse/非继承和中断；不得放宽原PinFile任意路径。 Owner: B. Depends on: T002.
- [x] T005 [US5] 在对象原生测试及合成acceptance-tag夹具验证G203：发布/校验/投影各可观测**真实未结束**原生IO、PID/birth/fileID、内核pending/完成及释放后join，有普通生产正控。仅marker/回调hold不通过；无法安全构造则保unverified停依赖，不装驱动改策略。 Owner: B. Depends on: T004.
- [x] T006 [US5] 在既有SQLite/installation/workspace原型及逻辑计费辅助中证明G204核心技术门：唯一安装分配、可计算受控payload/metadata/原key/失败残留的逻辑charge和unknown预留、有限profile/名额/CAS/native故障/fresh/冷重开；原capacity与共享围栏接缝可复用，不新建池。生产M2预算→Store/统一namespace/control/实际IO依赖仍须T009及后续Host验收，不要求原型提前完成整链。完整SQL/NTFS物理峰值界与真实原生满盘/控制恢复为deferred发布子项，不计passed、不准备VHDX。 Owner: A. Depends on: T003, T005.
- [x] T007 [US1] 依T002–006实际证据签收G201–203及G204核心技术子门、G205接口门、冻结具体Go端口签名/错误/物理owner/有限profile/输入指纹和A/B/C文件边界，重核宪章/规格；任一核心前置未满足不得进入依赖；物理发布子项deferred显式保留，不签全G204。只冻结技术接口，不代签最终业务、发布就绪或用户验收。 Owner: A. Depends on: T002, T003, T004, T005, T006.

## Phase 2 · 共享基础、原生对象与完整正式保存

- [x] T008 [US6] 在`internal/storage/sqlite/`、`internal/installation/`、`internal/workspace/directory.go`落实双工作区profile/新genesis及仅安装schema演进/维护入口：原key/当前auth、实际排空、单事务/ledger、fresh调查，不隐式迁移；已批准cold分支仅在完整身份/当前operator/显式确认/原owner下增加一次同值metadata事务，保持DELETE/EXTRA及所有逻辑事实，补真实故障/中断/fresh门，不重放DDL或转换模式；旧001全链保留。 Owner: A. Depends on: T007.
- [x] T009 [US5] 在安装预算表/operation owner及`internal/workspace/`原准入链实现有限总额/每区分配、持久预留/保留、CAS preview/确认调额、控制余量、安装candidateSlots持久分配/合计与区内有效依赖名额、原key/unknown及冷重开；不跨库双扣、不清理、不新建semaphore。 Owner: A. Depends on: T008.
- [x] T010 [P] [US1] 在T004原窄适配器落实正式对象/投影物理接口：有界流、Flush/冻结校验、当前Lease/fileID、流读与实际end/join；仅持有物理资源，不写正式表/授权/预算、不自行分配运行容量。 Owner: B. Depends on: T007, T008.
- [x] T011 [US1] 在workspace/SQLite非正式ObjectTransfer及同一operation owner落实上传意图/预留→unready→ready、精确length/hash、原key只查、同区命名空间/unknown调查；接T009/T010，不从扫描提升、不把ready当receipt。 Owner: A. Depends on: T009, T010.
- [x] T012 [US1] 在原candidate/preview链落实完整title/body/规范附件清单、独立摘要域、目标/主体/基线/TTL/有效名额及最终对象校验；预览无正式变化，旧001域/零附件M2文本适配不丢附件。 Owner: A. Depends on: T011.
- [x] T013 [US3] 在原`internal/storage/sqlite/commit_gate.go`与workspace提交owner落实原key优先、持久admission、冻结全部对象至实际SQL结束，同事务version/引用/Head/receipt/Audit；并发冲突/unknown新视图调查，不重放/第二保存器。 Owner: A. Depends on: T012.
- [x] T014 [US1] 在原HTTP/Host入口接通profile/transfer/完整preview/commit及辅助调查，binary从既有先鉴权/预留链分支；严格header/body/状态/Location/secret，旧001语义及限制不变。 Owner: A. Depends on: T013.

## Phase 3 · 历史、投影、生命周期与兼容

- [x] T015 [US2] 在workspace/SQLite查询及HTTP实现完整current/exact-version、metadata keyset页及身份/上界绑定cursor，正式关系解析object stream、同句柄完整hash/逐块当前鉴权，坏v1/好v2精确影响及无权受限拒绝。 Owner: A. Depends on: T014.
- [x] T016 [US4] 在workspace/SQLite派生operation及T010适配器实现提交后清单独立代、CREATE_NEW/计费/health、显式指定version再生成；目的地候选/不可信替换不覆盖，无latest可变文件/无AdmitSave重放。 Owner: A（物理适配修正仅B经冻结接口交付）. Depends on: T015.
- [x] T017 [US5] 在原close/资源owner接入对象/投影/stream/postcommit真实join、unknown及新准入cutoff；精确close metadata调查仍可借原有界分配，取消不解锁，物理排空后才关DB/pins/lease，B独立生命周期不被A关闭。 Owner: A. Depends on: T016.
- [x] T018 [US5] 在原auth/HTTP/调查路径补全当前权限、撤权/过期流交付、共享安装unknown与局部A影响/脱敏；binary已开始后的交付终止不拼第二JSON，原结果/物理收尾保持；安装维护/调额不从workspace许可推断。 Owner: A. Depends on: T017.
- [x] T019 [US6] 在原context/capabilities/创建登记/冷开路径贯通001与M2矩阵、原安装兼容与显式维护、外来M2受限拒绝、原key/profile/预算复用；拒未知/未来/缺库零补种。 Owner: A. Depends on: T018, T036.

## FR-025读面补缺（implemented / V212局部验证）

依据[plan §4.5.1](<plan.md#451-fr-025预算可观察性补缺>)；保留T009记账完成证据，公共读面已由[research R75]（待入库引用：`research.md#r75--fr-025本区逻辑预算只读链implemented--v212局部验证不代签v206`；提交树缺失，非可导航证据）接通。A串行拥有共享OpenAPI/SQL/owner/HTTP；不把本次工程交付当T025/V206通过，也不解除T019既有T018依赖。

- [x] T034 [US5] 在唯一OpenAPI冻结区预算只读GET/独立view（不污染调额输入）；在原Gate/Conn同一只读快照实现保守retained/reserved/unknown子集/available及非负溢出校验，明确当前安装assignment与区applied revision/profile一致性、拒不可信状态、零清理/退款；先行为正反测试red。 Owner: A. Depends on: T016.
- [x] T035 [US5] 在现有workspace/installation/HTTP原owner/ordinary claim接线，当前workspace.read/显式区授权、连续生命周期与原lease；安装assignment投影仅当前读权限，不借writer/operator，跨库不冒称原子。验证撤权/串区/旧profile/未打开/SQL及物理unknown拒绝、可信未结束metadata不清hold/NeedsInvestigation。 Owner: A. Depends on: T034.
- [x] T036 [US5] 记录当前输入与有效red→green；复验契约生成/严格DTO/公开脱敏、SQL/owner/真实HTTP正反及受影响normal/tag/vet，证明重复读零写/零双计和unknown不退；组件证据不代签T025/V206真实满额/调额/完整重启。 Owner: A. Depends on: T035.

映射：T034–T036→FR002/018/023–025、SC008–009/012–013、V212；T025/V206须实际读取并核对区保留/预留/可用额度及unknown子集，不只检查安装分配DTO。

## Phase 4 · 独立真实Host验收

C使用A集成的**已冻结完整快照/实际exe**及私有缓存/root；不与正在写核心的进程共享runner/cache/安装。T020–027可内部拆合成案例并行，但当前不标[P]：它们共享冻结/故障夹具与测试文件，先由C串行确认可靠边界。

- [x] T020 [US1] 新`tests/acceptance/resource_object_windows_test.go`运行V201：真实接收/preview/confirm、全字节/关联、缺失/未完成/hash错/引用前替换、零错误正式保存及产品值边界。 Owner: C. Depends on: T019.
  - 已完成子片：[plan §4.3.2](<plan.md#432-t020普通host的坏引用与引用前替换implemented--r95v201仍partial>) / [R95]（待入库引用：`research.md#r95--普通host坏引用拒绝与原save显式调查implemented--t020v201-partial`；提交树缺失，非可导航证据），C/FR004–009/014、SC003，五种真实坏引用及去刺激有效red、普通产品正控/反例各三轮完成。preview拒绝保持409；已准入SAVE按503/COMMIT_UNKNOWN保留原owner，先B CRUD再原key显式reconcile取得drained/rejected，才正常退出/新认证核原Head/回执。R95当时尚待的真正网络短输入/产品边界已分别由R96/R97补证，不把截短ready对象代签网络短输入；完整T020签收见R97。
  - 已完成网络短上传子片：[plan §4.3.3](<plan.md>) / [R96]（待入库引用：`research.md`；提交树缺失，非可导航证据），Owner C、T019依赖满足，FR004–006/011/017–020/022及SC003/005/009局部。真实100→65536/65537 bytes→CloseWrite，普通Host三轮原key accepted/unready/无receipt、原残留与持久heldBytes在拒绝辅助reconcile/B CRUD后守恒。已按唯一OpenAPI修复unready调查投only-ready成功DTO的VIEW_DELIVERY_FAILED；新操作DTO仅unready带hold，上传201仍only-ready、既有ready wire字节不变。十三步完整层含协议/HTTP normal/tag/SQL读围栏/生成漂移/vet及有效full-input red，610输入无漂移。整区预算/正式读在fenced期间仍拒绝；仅精确helper异常收集，不称closed、fresh或退额；R96当时未勾整项，现原剩余容量义务已由R97补齐。
  - 已完成实际产品容量子片：[plan §4.3.4](<plan.md>) / [R97]（待入库引用：`research.md`；提交树缺失，非可导航证据），C/FR004–009/012–013/018/024–025、SC002/009/012局部/V201。默认/预分配前显式最大profile分别真实16/64MiB、32/64独立ready ObjectId、64/256MiB逐引用payload及精确+1、合法1MiB JSON/+1；预算和槽不遮住边界，拒绝后原key无成功、Head/receipt守恒，B CRUD及正常冷开全部字节通过。实际profile-red暴露原创建漏传typed参数，按先设计/analyze/SQL负例再原fresh/pristine接线修复，不改open或准入guard；界内完整上传负控有效失败。368的613输入、十二步与三包normal/tag已过，369在同实际exe重验R94–R96各三轮；完整T020/V201收口，不代签后续任务或物理发布验收。
- [x] T021 [US2] 新`tests/acceptance/resource_history_windows_test.go`运行V202：A/B各3资源×2版/v1两对象-v2替换移除、多页/跨主体游标、完整正常Host退出/新认证冷开全部bytes/receipt、v1坏v2好。 Owner: C. Depends on: T020.
  - 已完成：[plan §4.3.5](<plan.md>) / [R98]（待入库引用：`research.md`；提交树缺失，非可导航证据），614冻结输入的370普通Host验证含同活owner真实主体cursor、固定upper6后续v7、多页、完整正常冷开、v1精确坏引用而其余A/B可用及不修复。两类有效去刺激red后T021与共享helper原V201各三轮通过，相关vet/指纹闭合；生产未变才按精确差集复用R97normal/tag。R是read-write主体做GET，不混称只读/Host签发。只勾T021/V202，不代签T022–T029或003前置。
- [x] T022 [US3] 新`tests/acceptance/resource_commit_windows_test.go`运行V203：同基线两客户端10轮恰一成功、原key/换输入主体/跨区、真实admission/commit unknown和丢交付，fresh原key调查零重放。 Owner: C. Depends on: T021.
  - 首片已按[plan §4.3.6](<plan.md>) / [R99]（待入库引用：`research.md`；提交树缺失，非可导航证据）实现并局部验收：C/FR008–011/013/023–024、SC004及SC005丢交付局部。615输入，两真实会话十轮一成功一冲突、原key同/改输入、真实另一DB主体和跨区key、200 headers后不消费receipt及完整正常冷开；同build合法fresh-baseline和原始私有JSON两类有效负控后，十轮case三轮/相关vet通过。全部结果先join再断言，隐私覆盖原body/未知字段/decoded Windows路径及headers/trailers；未变生产/包源按精确指纹复用R98/R97。该首片当时未勾T022；后续真实unknown见下行R100，复用既有M2/严格saveNativeFixture，不另建产品故障API。
  - 真实unknown子片已按[plan §4.3.7](<plan.md>) / [R100]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成：Owner C，FR008–013/018–020/023–024、SC005/V203。616输入，真实M2 admission三处/formal六处逐次FSYNC1034，去注入有效red及同build三轮（27故障位置、6正控）/相关vet通过；A原排他/围栏/ready bytes保留时B附件新增更新读正常，精确异常进程结束后normal新Host原key/fresh显式调查为原rejected或原committed/唯一receipt，原无行只报history unavailable且不重试。hot原已知receipt不称physical已结束，fresh成功POST正文完整对比且raw/decoded/headers脱敏；settled budget与重复调查守恒，不把异常收集称closed/硬断电。与R99已齐全candidate正式冲突、应用丢交付及R95坏引用组合，现按SC005四类勾原T022，不代签T023–T029/003前置。
- [x] T023 [US4] 新`tests/acceptance/resource_projection_windows_test.go`运行V204：真实写失败/候选冲突/缺失陈旧，显式再生成，原Head/receipt/候选bytes守恒。 Owner: C. Depends on: T022.
  - 普通产品首片已按[plan §4.4.11](<plan.md>) / [R101]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成：C/US4/FR015–017、SC006局部/V204。617输入，实际同FileID坏candidate bytes、有效v1清单写入v2的陈旧、精确leaf改名保留形成缺失；现场health/read不修复/消费candidate，指定旧version新key精确再生、原key不重写、原candidate末尾原样确认、正式内容/receipt/B及完整正常冷开守恒。先只读analyze后两类有效red、同build三轮/相关vet已过；无产品改动，按精确输入复用R100/R99/R97。该R101首片当时未勾T023，实际目标碰撞后续见R102；当时真正WriteFile失败仍待（后续见R103）。374仅独立Win32范围锁可行性，R101未建新hook，不用ACL假设/primitive或随机新代冒称Host故障。
  - 原目标占用补片已按[plan §4.4.12](<plan.md>) / [R102]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成：A串行集成/C外部验收，US4/FR015–019/023–024、SC006/V204。622输入，原实际generation/原CREATE_NEW真系统冲突，不造返回error；normal空函数与严格tag scope/image分列，报告/候选完整root、首次Close及拒绝前无文件阶段已补齐。去占用有效red后实际三轮，原key不重复IO、新代成功/旧candidate保留、无新receipt/Head、B及普通CLI冷开守恒；当前四包normal/tag/两种vet、同normal exe的T020–T022关联代表链通过。包条件skip保留不算通过；R102当时不勾T023，WriteFile补证后续见R103。
  - WriteFile补片已按[plan §4.4.13](<plan.md>) / [R103]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成：A/C，FR015–019/023–024、SC006未知保留/V204。627输入，原manifest peer同FileID真实范围锁/原WriteFile33；normal空观察和严格tag分列，peer/report先root、首次Close不结束原writer。auxiliary原key/reconcile不清理/无receipt，预算与实际排他保留、B新增更新读；proof的Native key/version/first-end绑定及零字节oracle已修正。去lock有效red后实际与proof反例各三轮、当前四包normal/tag及两种vet、同build normal代表链和旧真实碰撞通过，结合R101–R102勾原T023。异常收集不是产品drain；R103当时待验的T024实际join/newepoch/九组合后见R104–R106，不给R103故障分支倒签drain，不新增规格外前置。
- [x] T024 [US5] 新`tests/acceptance/resource_drain_windows_test.go`运行V205：G203实际pending三个阶段×取消/超时/断连九例、每例B新增更新读取、未释放前排他/notclosed、实际join后newepoch；全route适用auth/共享unknown/秘密正反。 Owner: C. Depends on: T023.
  - verify三例首片已按[plan §4.4.14](<plan.md>) / [R104]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成：A共享桥/C外部验收，FR002/012–014/018–020/023–024、SC007 verify及SC008局部/V205。632输入，原正式GET/SQL关系/Freeze与真实外部oplock，原Host不同进程线程持续kernel pending；cancel/deadline/TCP断连后notclosed/实际排他/B CRUD，仅解自有blocker后真实join/first Close、drained/newepoch/bytes与receipt。报告先root/Write/Sync/known first Close再完成目录发布，不吞end错误重试；有效current事实正控和十项单破坏已补齐。无oplock有效red后三模式各三轮、当前normal/tag四包/两种vet和同build关联Host链通过，不改平台注册guard或业务error，不算T024整项；R104当时另六例，projection后续见R105，publication后续见R106，当时剩余安全/共享unknown后续见R107–R109。
  - projection三例已按[plan §4.4.15](<plan.md>) / [R105]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成：A/C，FR008/011/015–020/023–024、SC007 projection/SC008局部/V205。637输入，原writer已知Close后真实FreezeProjection，ordering目录不算IO，原native open触发parent IRP完成及原不同进程线程持续pending。WithoutCancel下client cancel/deadline/RST后A notclosed/排他/B CRUD，仅解自有blocker后原Frozen first-end/join、drained/newepoch/原key同generation/正式bytes与receipt守恒。独立thread/每次partial lease first-end及有效decode/原key事实unit已补齐。有效去oplock red后各三轮、当前normal/tag四包/vet及同build旧verify/CREATE/Write33和normal代表链通过；R105当时T024不勾，publication后续见R106；当时原安全共享整项后续见R107–R109。
  - publication三例已按[plan §4.4.16](<plan.md>) / [R106]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成：A/C，FR002/004–006/011/018–020/023–024、SC007 publication/SC008局部/V205。642输入，原writer已知Close后原FreezeObject真实pending，原SQL ObjectID/key/length/hash绑定；原Gate finish WithoutCancel不改。cancel/deadline/RST期间notclosed/排他/B CRUD；只解自有blocker后真实Frozen first-end/join/drained/newepoch/原key同ObjectID ready无receipt、原v1守恒及实际v2正式引用bytes。有效去oplock red后各三轮、当前四包normal/tag/vet及同build旧verify/projection六组合、普通代表链通过；合并R104–R106物理九组合完成。公开DTO/header错误attempt保留，不算red；R106当时不勾T024，所余全route权限/关系/秘密与安装共享unknown后见R107–R109；不新增故障API。
  - 安装共享unknown已按[plan §4.4.17](<plan.md>) / [R107]（待入库引用：`research.md`；提交树缺失，非可导航证据）补齐本片：C/FR002/011/020/023–024、SC008共享/V205。643输入，原finalizeFixture installation FSYNC1034/零open-owner门，26实际合法入口及六原TCP Expect-before-body均503安装unknown，raw/decoded/header/trailer/完整日志秘密检查、A/B源及安装排他保持。真实Body先root/缓存首次end，B秘密完整，target cold前后及原candidate拒绝前后全树守恒；原key显式调查不重放，fresh预览才确认。去native注入和B正文safeMessage/header/trailer四有效red后整例三轮/vet，同build普通代表及R106逐源复用完成。精确异常收集非drain；R107当时不勾T024，所余普通权限/foreign后续见R108/R109，现原T024收口。
  - 普通权限补片已按[plan §4.4.18](<plan.md>) / [R108]（待入库引用：`research.md`；提交树缺失，非可导航证据）局部验收：C/FR002/020/023–024、SC008/V205；644输入，既有strict两次离线helper/三Host生命周期case三轮，每轮125拒绝/30before-body，实际A读写/B全route及安装无operator、缺失/坏token、旧未到期token因grant_version替换被拒、短token先正控再自然expiry。两有效red/vet，预算仅去请求correlation/空bearer仅新client构造、原raw隐私与源正式守恒；精确源/集合/报告链复用未变包，不新增helper/API或假Grant.Action降权。R108当时foreign剩余未勾，现R109已补齐并勾原T024。
  - 最后foreign补差已按[plan §4.4.19](<plan.md>) / [R109]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成：C/FR002–003/005/008/010/012/015/023–024、SC008/V205。645输入，当前真实A/B权限/相同bytes独立对象、正确B epoch/base后十精确409/404，双区正式DTO/全部bytes/receipt/Head/epoch/projection守恒；两本区原candidate末尾各真确认，完整正常冷开验证新旧版本。仅新acceptance，原wire first-end/raw隐私，合法审计计数不误套全库不变；同build本区对象201及秘密观察两有效red后三轮/vet，递归精确复用R108–R106。组合R104–R108现勾原T024，T025已就绪，未代签T025或完整002/003。
- [x] T025 [US5] 新`tests/acceptance/resource_budget_windows_test.go`运行V206：运行32/64与持久空间/profile/metadata/候选界分离，各区尚未满但安装candidateSlots分配已满＋重启/unknown依赖不退的实例、A满B、全满原key/close/管理、调额preview/CAS/无权/真实budget事务失败unknown/完整重启不双计，生产Store/统一原key/control链必须真实接通，不靠重启清零/删残留。逻辑满额不代签真实盘满；原生ENOSPC及完整物理界另列deferred发布验收。 Owner: C. Depends on: T024.
  - 首片已按[plan §4.5.2](<plan.md>) / [R110]（待入库引用：`research.md`；提交树缺失，非可导航证据）局部验收：C/FR002/011/018/020/023–025、SC009管理局部/SC013预算正常并发重启，646输入，真实两当前operator同revision的CAS一胜一冲突、原typed key/陈旧或换digest拒绝、非空A closed/fresh resize、纯GET严格409/UNSUPPORTED_SCHEMA且不写同步，原真实writer再应用、完整cold旧key不双计、A-only真实权限/Expect-before-body及raw隐私。worker全root/first end且两结果join后才断言，两有效red后三轮/vet通过；生产/契约/既有helper未改，按源/集合/报告链复用当前normal/tag。R110当时剩余的持久slots/A满B/global管理后续见R111；runtime32/64、保留bytes/metadata满额及真正budget unknown仍原T025，不提前勾选或把逻辑满当物理ENOSPC。
  - slots片已按[plan §4.5.3](<plan.md>) / [R111]（待入库引用：`research.md`；提交树缺失，非可导航证据）局部验收：C/FR002/011/017–020/023–025、SC009/SC013局部，647输入。default4096/maximum-slots16384真实A/B+30个新UUID正式承诺全额、两区各1有效候选仍未本区满；安装新提议聚合越界按原schema校验409，本区满仍429。终态退有效slot不退retained，A closed/fresh缩1且新UUID承接S−1保全安装满，B CRUD/原key/管理/close，cold承诺/候选保留均两profile各三轮；两有效负控、纯first-end/decoded-key回归三轮及vet通过。正向交换现完整root/首次end，所有Host最终日志含早失败路径扫描；纯转义key有效red后修复。逐源/集合/报告链复用未变包；native budget unknown首片后见R112，runtime/bytes/metadata真正满额、未结束/TTL依赖继续原T025，不勾整项。
  - 原预算native未知首片已按[plan §4.5.4](<plan.md>) / [R112]（待入库引用：`research.md`；提交树缺失，非可导航证据）局部验收：A/C、九FR及SC009未知局部/SC013，652输入。normal直通/tag在原static SQL writer实际安装FSYNC1034、after原uncertain后记录同ref/Usage1，key/fullinput/fence/source/native排他保留；0控制/1实际unknown各三次，fresh本轮均wholeold/no-key且原POST不重放，无journal删除/ref退款。nofault有效red、actual Store/Owner/quiet及pure/image单位、当前四包normal/tag/两vet和同build旧普通预算/slots/核心链通过。fresh-new期望整份从original构造、positive first-end/全Host日志机制修正，cold库存仅精确host.lock metadata，缺安装key原码404。异常结束不算Store first-end，不把未观测new/unresolved补签或新增三态全排列门；R112当时T025仍未勾，bytes满后续见R113，runtime和原fresh/依赖语义继续。
  - 保留bytes满额片已按[plan §4.5.5](<plan.md>) / [R113]（待入库引用：`research.md`；提交树缺失，非可导航证据）局部验收：C/FR002/011/017–020/023–025、SC009/SC013局部，653输入。非空A公开retained+reserved精确F且metadata>payload，closed/fresh F−1拒/F成功；纯GET陈旧assignment不repair，A preview/一byte实际上传429而原key/正式读/B CRUD可用。安装total精确control+charged+unknown+全部allocation，新一byte提议按common plan请求total429，不是profile slots409；旧结果/close/有限fresh扩A及total、实际writer恢复、正常cold不退款均三轮。原root/first-end/全Host最终日志，所有已知raw/body/name/title请求前登记；同build额外留A1MiB实际201及秘密观察两有效red、纯回归三轮/vet通过，逐源/集合/报告复用R112normal/tag。不代runtime/TTL/未知全部变体/物理满盘，不勾T025。
  - runtime片已按[plan §4.5.6](<plan.md>) / [R114]（待入库引用：`research.md`；提交树缺失，非可导航证据）验收：C/FR002/011/018–020/023–025、SC009/SC013运行界局部，654输入。普通M2 A31/BCRUD、B31+context1全63、适用oldkey/close/管理均prebody429；12s内原body补齐/final400/首次end、公开返额再占三轮，含control32/64仅原组件当前三轮分列。两有效red、纯first-end/vet、完整source/epoch/receipt及cold守恒。当前同C SQL两项TTL/unknown/跨页依赖各三轮、原native Store先真实Close才返ref四ordinal和普通CAS/slots/floor代表链四步0；结合R110–R113覆盖原T025现勾，不新增HTTP control逃生API、live-owner或三态全排列门。R110–R113当时各partial结论保留为历史，异常收集仍非drain/refund，物理ENOSPC/峰值deferred不签。
- [x] T026 [US6] 新`tests/acceptance/installation_upgrade_windows_test.go`运行V207：非空001原安装显式升级仅安装库、原源字节/身份/receipt、原文本及M2同Host闭环，维护未排空/版本ledger/无权拒绝、真实故障/进程中断/unknown fresh三态。 Owner: C. Depends on: T025.
  - 普通mixed-profile片已按[plan §4.2.6](<plan.md>) / [R115]（待入库引用：`research.md`；提交树缺失，非可导航证据）局部验收：C/FR013/021–022/024/026、SC010/013。655输入，normal strict新schema1安装、非空M1/source/receipt，open-owner/ledger/伪nonce/target及真实非operator拒绝；唯一显式安装升级后同普通Host M1继续并M2二进制两版，完整正常cold旧key/bytes/receipt/FileID三轮。Same-build省升级和header秘密两个有效red/vet；positive roots最终核首次Body end、全Host日志，没改旧helper/产品，精确未变包链复用。R115当时未勾T026：原真实中断/恢复已有严格case需当前构建复验，真实原FSYNC unknown独立Host差集当时沿原任务（现R116–R117完成），不新增三态全排列或物理powerloss门。
  - 原升级native与已有中断恢复按[plan §4.2.7](<plan.md>)执行：A/C、FR002/011/013/018–022/023–024/026、SC010/013、V207，依T025/R115普通片已验。原唯一db.UpgradeInstallation/单ref之上normal直通、严格tag原currentStore/input/schema1/零owner，真实FSYNC BOOL0/1034而原分类后报告同ref/fence；不新产品fault API、不清未知。已按[R116]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成只读analyze、实际双preview pre-repair red/currentDB计划修复、nofault有效red、660当前三轮/normal-tag四包与两vet；原input/key/ref未知保留，异常收集非排空。旧case硬绑定main合成root，按相等源集合/字节及同SHA产品复制运行，TEST helper另从main编译；mixed及两旧cold恢复/释放正控通过，但旧interrupt直接cold-open遇journal未ready，整related仍failed。R116当时未验的cold差集已按[R117]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成plan4.2.7的R28反馈（C/FR013/021–022/024/026、SC010/013、V207）：普通journal拒开/DB-J-bootstrap零写，原strict CLI完整old确认后才新normal，release-positive不变、原SAVE receipt按值DeepEqual；原HTTP/reader/竞争者完整root及first-end/join、os.SameFile。660当前输入，同build省恢复有效red、三个旧case各三轮、普通mixed/当前vet和原Store first-end四ordinal通过，产品/依赖/旧helper不变，精确复用R116源/集合/报告SHA；现签原T026，不新建三态全排列/断电门。
- [x] T027 [US5] 扩展现有writer外部夹具并新增对象恢复案例运行V208：三模式各10实际第二进程，严格native失败零正式保存，重获排他/对象与原历史验证后才新写，非硬断电声明。 Owner: C. Depends on: T026.
  - 已按[plan §4.3.8](<plan.md>) / [R118]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成C/FR006/019/024、SC011/V208普通M2差集：保留旧M1 SQLite helper，不强加测试赢家formal提交；新strict TEST-only真实lease/pin contender无SQLite连接，continuous/共同barrier simultaneous/原pinned known-idle Host异常结束各十，输者native前置拒绝零formal。赢家真实hold时Host open409且无epoch，所有原pin/lease已知首次end+child Wait后才原Host新epoch，完整原M2对象/历史/receipt/FileID守恒再public新写/cold。全部partial process/pipe/handle root及首次结束；当前662输入，同build真实提前release+Wait使Host open200及秘密header两个有效red，M2三模式各十/pure首次end三次、原M1三模式兼容各十和相关vet全过，源/集合/报告哈希精确复用未变生产包。现勾原T027；不称硬断电，不新增产品API/授权或helper宽泛权限，也不代T028–T029。

## Phase 5 · 契约、回归与工程汇总

- [x] T028 [US1] 运行V209的契约/bytes/normal与tag测试、vet及受影响001保存/安全/排他/生命周期回归，重建实际exe比对全部源码/依赖/profile；有条件才race，否则明确环境原因skipped，不自改CGO/下载工具；失败保留并修复重验。 Owner: A（C复核外部记录）. Depends on: T020, T021, T022, T023, T024, T025, T026, T027.
  - 已按[plan §6.1](<plan.md>) / [R119]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成A执行/C只读复核：662输入，现有五Python/Go独立bytes/全normal-tag及两vet等二十步0、fresh普通/diag/两TEST helper和完整source/deps/profile；same-C原001二十一个父case零SKIP，真实候选900秒耗时901.02s，mod verify实际all modules verified。包条件SKIP不代V201–V208，R118到当前逐源/路径集合仅Doc3差异及原报告链复用；CGO0 race skipped。保留原校验政策误配、Python实参未执行目的脚本而取消、既有003私有root漏配三次失效/失败尝试和当前重验；只新ignored runner/报告及Doc3，未改产品/旧验证定义、不重复writer十轮。现勾T028，不代T029或003。
- [x] T029 [US6] 在本plan/research/tasks及README必要入口汇总V209最终US/FR/SC覆盖、实际命令/退出码/输入/进程/证据/限制/本地链接；保留全部失败与未验项，分别汇总核心工程是否完成与发布是否就绪；明确真实盘满/完整物理上界deferred、所需环境及发布/相关声明前触发，不把阶段完成/子会话审阅当业务验收，不操作旧Host退役/发布。 Owner: A. Depends on: T028.
  - 已按[plan §6.2](<plan.md#62-t029v209-核心工程最终汇总implemented发布未就绪>) / [R120]（待入库引用：`research.md`；提交树缺失，非可导航证据）完成：六US/26FR/13SC的原核心映射与实际命令/输入/四镜像/过程/失败/限制，C只读指出的旧未运行句、runtime与retained两轴、Doc4增量均修正；不新增业务门。393预检已核全部历史R94–R119实际成功入口、392/391源桥、当前非Doc4源/集合/实际镜像/日志、36稳定任务与链接；最终同检查器核全部checkbox与四doc精确SHA。核心工程完成，物理发布未就绪/race skipped/003生产未代签；只Doc4和ignored核对产物，无产品/依赖/旧验证定义修改。

## 渐进重构首片 · 原physical writer序列（implemented；不替代Phase 3–5）

来源：[plan §4.6](<plan.md#46-已接受架构方案的近期保行为切片>)与[scope §2.1–2.2](<../../docs/product.md#21-保留内核的分阶段演进>)；权限仅见[项目授权记录](<../../.specify/memory/authorization.md>)。首片可在T016 partial期间完成，不将T016提前勾选，也不新增所有重构完成才可继续002/003的前置。以下共享文件均由A串行修改，不标[P]；后续切口按真实交接另细化，不暗开M4/003 T006或改变保存语义。

- [x] T030 [US1] 在`internal/installation/workspace_object_transfer_windows_test.go`补完整payload后尾部EOF探测错误的原生负例（兼US4/US5）：逐次读取当前授权、错误不被n==length掩盖，零成功/unknown原owner/hold/ticket/竞争拒绝/原键不再读source；运行新增用例和既有native上传/投影正控建立保行为基线，记录V210。 Owner: A. Depends on: T015.
- [x] T031 [US1] 在`internal/installation/workspace_object_transfer.go`增加原`objectTransferPhysical.writeFlushAndClose`并替换上传及`workspace_resource_projection.go`两处重复序列；不动freeze/SQL/冲突/清marker/Close编排，不新增接口/池，记录错误检查顺序的受控变体red与修复后的V210 green（兼US4/US5）。 Owner: A. Depends on: T030.
- [x] T032 [US4] 运行V211的native/SQL/workspace/HTTP受影响normal/tag回归及normal/tag vet、格式/diff核对，覆盖known冲突、ready unknown与physical结束后settle unknown、health与postcommit；检查同owner/原key/授权/实际结束不变（兼US1/US5）。 Owner: A. Depends on: T031.
- [x] T033 [US5] 在本plan/tasks及既有research追加首片实际命令/退出码、输入指纹、red/green与失败原文/限制；仅按证据勾选T030–T033，不代签T016/完整M2/发布门，给下一切口实际依赖。 Owner: A. Depends on: T032.

映射：T030–T031→FR004–006/018–020/024–025、SC002–003/007–009/012、V210；T032–T033另覆盖FR015–017/US4、SC006与V211。SC007完整三阶段×三场景、V201–V209及物理发布deferred义务不由本首片代签。

## 调度、门与覆盖

- 当前进度只见本页“当前状态”；授权只见统一记录。下列为依赖规则而非当前停止线，历史“只生成任务/仅T001–T007/不开放T008”不再作为现行授权副本。受影响设计/任务改动须重新只读分析，历史无阻断不替新版本签收。
- T003与T004为最早独立技术分支；T005接T004，T006待T003/T005；G201–203及G204核心技术门全部实际满足才T007/G205。T007后T010可与T009独占文件工作，T011汇合。核心A链不并行抢写。
- 文档六个US/FR001–026/SC001–013映射以plan§6为准。T002/008/009分别产协议、profiles/维护、预算；T011–016产US1–4；T017–019产US5–6；T020–029独立验收。没有FR因未来领域不明而被塞入通用平台。
- 技术门或验收失败即停其依赖，先保留原失败/输入再修复；门后源码变化重新冻结/重跑受影响部分，不把全部历史一刀重置。不能跳过G203/SC007或G204核心逻辑计费证明；不得把deferred物理项签通过或把核心工程汇总称发布就绪。

## Verification

下表保留各门/业务验收义务与**历史命令模板，不是尚未执行声明**；V201–V208实际原任务范围见R94–R118、V209当前回归见R119/最终汇总见R120及页首。原R7/R16等截面不覆盖当前；示例宽选择器不保证是每轮实际命令，精确Args/Exit/输入/过程请取相应实际JSON。不以空选择器/SKIP算pass，局部技术实验不当最终业务验收。Windows amd64/本地NTFS、固定离线Go/SQLite兼容、合成安装/当前原生认证、normal/tag真实exe为共同前置；日志只`.data/logs/002-validation/`并脱敏。

| ID | 所需命令/过程与可观测结果 | 覆盖 / 责任 |
| --- | --- | --- |
| G201 | `tools/go.ps1 test ./internal/storage/sqlite ./internal/installation -run <固定升级及profile选择器> -count=3`＋独立中断进程；完整旧/新schema精确证据，零隐式变更/重放 | FR021–022/026，SC010/013；T003/A，最终T026/C |
| G202 | `tools/go.ps1 test ./internal/platform/windows -run <固定对象原语选择器> -count=3`；真实Win32正反/Flush结果/fileID与句柄结束 | FR004–006/016，SC002–003/011；T004/B |
| G203 | 同adapter实际pending原生夹具，逐阶段记录PID/birth/fileID/原调用/内核未完成/释放join及生产正控；不能可靠构造时明确技术阻断 | FR019/024，SC007；T005/B |
| G204 | 实际SQLite逻辑预算/CAS/native故障/完整fresh与可计算metadata charge；总额/份额/unknown不误退可证。完整物理上界/原生满盘control为deferred发布子项，不计本核心门passed | FR018/025–026，SC009/013；T006/A |
| G205 | 核对G201–203及G204核心门实际命令/inputs/正反（物理发布项明确deferred）、T002双消费者/契约及具体端口，当前宪章/权限/图无冲突 | 全技术前置；T007/A；不是最终业务签收 |
| V201 | `tools/go.ps1 test ./tests/acceptance -run '^TestV201' -count=3`；ordinary normal Host真实字节上传/确认/坏引用反例，见plan§6 | US1/SC001–003；T020/C |
| V202 | 同包`-run '^TestV202' -count=3`；完全退出/新进程全版本关联/bytes/receipt比对、多页/坏对象隔离 | US2/SC001–003/008；T021/C |
| V203 | 同包`-run '^TestV203' -count=3`；至少10并发轮/真实故障/原key fresh调查、唯一效果 | US3/SC004–005；T022/C |
| V204 | 同包`-run '^TestV204' -count=3`；投影真实失败/冲突/再生与正式/候选守恒 | US4/SC006；T023/C |
| V205 | 同包`-run '^TestV205' -count=3`；至少9真实pending排空case，每例B三操作及当前auth/共享unknown/secret扫描 | US5/SC007–008；T024/C |
| V206 | 同包`-run '^TestV206' -count=3`；真实默认/硬最大及超限、全逻辑额原key/close/管理、实际生产budget unknown/CAS扩容/重启；物理发布子项独立deferred | US5–6/SC009/013；T025/C |
| V207 | 同包`-run '^TestV207' -count=3`；原安装与001目录真实兼容/显式窄升级及失败中断/当前operator/unknown恢复 | US6/SC010/013；T026/C |
| V208 | 同包`-run '^TestV208' -count=3`；每种writer模式≥10实际OS进程，失败零formal/reacquire后真实保存 | SC011；T027/C |
| V209 | `tools/go.ps1 test ./... -count=1 -timeout=1200s`、normal/tag `vet ./...`及受影响tag测试；现有契约生成/漂移检查、新旧bytes两个消费者、全链接与记录hash；核心与发布就绪分开，保留deferred物理验收。race仅实际满足CGO条件才运行并记录条件。验收exe设置明确，真实900s TTL按语义受影响重跑，未变才有指纹依据复用 | 全FR/SC012与001回归；T028–029/A/C |

### V212 · FR-025只读预算观察（局部验证完成；不代签V206）

T034–T036执行前冻结实际测试名与输入，使用项目runner对SQL算术/unknown计费、原owner生命周期/当前读权限、真实HTTP预算view正反分别执行非空选择器；随后受影响包normal/tag test及vet。记录每步命令/退出码/输入与SKIP，先有行为red再green；反例含全局revision推进而目标assignment未变仍可读、目标值/profile真正错配不伪造额度、读取零副作用。契约漂移与Go/Python现有字节消费者复验其受影响范围，不改旧域。未实现前不预填Passed；T025/V206另在完整Host验证真实满额、unknown保留、调额及完整重启。

当前实际证据：[339焦点](<../../.data/logs/002-validation/retention-observation-339-focus-fixed-results.json>)SQL六父例、原owner pure两父例、真实native认证/TCP一父例，各normal/tag三轮且无SKIP；[339分层复验](<../../.data/logs/002-validation/retention-observation-339-full-fixed-results.json>)协议精确路由复验、tag六包、两种vet、生成漂移/四个Python消费者检查均0。此前[完整normal](<../../.data/logs/002-validation/retention-observation-339-full-results.json>)仅旧28路由数量断言失败，其余五包通过；更新为29并补新路由精确权限/无body/DTO断言后单包复验，未修改产品逻辑掩盖失败。输入与允许的测试/文档差异、SKIP及未验故障组合见R75和[340完整性核对脚本](<../../.data/logs/002-validation/retention-observation-340-check.ps1>)；核对报告不是新业务测试。

### 首片重构验证（V210/V211局部验证完成；不代签完整M2验收）

| ID | 必须运行的命令/过程与可观测结果 | 覆盖 / 责任 / 环境 / 当前证据 |
| --- | --- | --- |
| V210 | 经`tools/go.ps1 test ./internal/installation -run '^(TestWorkspaceObjectTransferNative.*|TestWorkspaceResourceProjectionNativeExactGenerationsCurrentDenialsAndReopen)$' -count=1 -v`建立基线；新增probe-read负例选择器在受控错误变体必须实际断言失败，再恢复正确error→length顺序；正确实现同选择器`-count=3`通过。检查原错误/零成功/原owner及普通ticket/full hold/竞争拒绝/原键零source读取；未知fixture不Drain/Close/删除 | US1/US4/US5，FR004–006/018–020/024–025、SC002–003/007–009/012的局部覆盖；T030–T031/A；固定Windows/amd64+NTFS+离线兼容profile/合成数据；[323基线](<../../.data/logs/002-validation/refactor-writer-323-baseline-results.json>)4父例通过，[受控red](<../../.data/logs/002-validation/refactor-writer-323-red-results.json>)真实断言失败，[恢复green](<../../.data/logs/002-validation/refactor-writer-323-green-results.json>)4父例各三轮通过。red只证测试有效，不宣称旧实现缺陷 |
| V211 | `tools/go.ps1 test ./internal/installation ./internal/storage/sqlite ./internal/workspace ./internal/transport/http -count=1 -timeout=1200s`及相同包`-tags=aboard_acceptance`；normal/tag `vet`相同四包；平台对象/投影相关native回归、Go格式/diff与本次修改的文档本地链接核对。上传/投影/health/known冲突/SQL unknown及postcommit保持原协议，所选测试非空；明确SKIP，冻结输入及命令，不以控制流模拟冒称所有native Close故障已测 | 同V210并加US4、FR015–017、SC006；T032–T033/A；同固定环境，native/SQL/公开HTTP分层记录；[323回归](<../../.data/logs/002-validation/refactor-writer-323-regression-results.json>)四包normal/tag、两种vet、相关native及diff均0，504输入无漂移；leaf-symlink权限不足SKIP，[文档核对](<../../.data/logs/002-validation/refactor-writer-325-post-docs.json>)另核链接与仅文档差异。不是V201–V209或全Host/真实盘满验收；CGO0 race skipped |

每个实际结果须追加其命令/开始结束/退出码、源码及实际images/profile指纹、脱敏JSON位置与断言范围；历史失败不删。

### 分阶段决议前的实际状态（2026-10-21，历史截面；停止线已由当前决议取代）
### 分阶段决议后的历史截面（2026-10-21；非当前进度，现状只见页首）

分阶段决议前后的实际状态历史截面（2026-10-21）；不再作为当前进度，原文见本单元。

[迁移正文](<archive.md#tasks-phase-decision-history-20261021>)。

