# 007-knowledge-first-slice 历史档案

> 只读：历史原文；不是当前需求、设计、派单、权限或进度 owner。归档日期：2026-11-26。当前入口：[spec](<spec.md>)、[plan](<plan.md>)、[tasks](<tasks.md>)；权限唯一见[项目授权记录](<../../.specify/memory/authorization.md>)。原失败、unknown 和未验结果不因迁移改变，当前有效义务仍由原 owner 承接。

## 迁移索引

- [horizon-replacement-candidate-history](<#horizon-replacement-candidate-history>)：原 `plan.md` §3.3.4（L166–177）；用户已准唯一 Horizon 替换候选（2026-11-09），已被 §3.3.8 取代。
- [horizon-four-thread-history](<#horizon-four-thread-history>)：原 `plan.md` §3.3.6（L193–208）；唯一 Horizon 四推理线程候选（2026-11-10），已被 §3.3.7／§3.3.8 取代。
- [horizon-single-gpu-history](<#horizon-single-gpu-history>)：原 `plan.md` §3.3.7（L210–228）；唯一同 Horizon GPU 候选（2026-11-10），已被 §3.3.8 取代。

- [horizon-replacement-candidate-history](<#horizon-replacement-candidate-history>)

<a id="horizon-replacement-candidate-history"></a>
## 归档单元：horizon-replacement-candidate-history

[原位置](<plan.md#334-用户已准唯一horizon替换候选2026-11-09>) · [现行入口](<plan.md#334-用户已准唯一horizon替换候选2026-11-09>)

<!-- specs-archive-unit: {"archived":"2026-11-26","body_sha256":"d446d5c5e2e7604e4091648be58da9d7729c01f0c1813fecb7e962a57e5641ed","current":"plan.md#334-用户已准唯一horizon替换候选2026-11-09","id":"horizon-replacement-candidate-history","reason":"另有批准：用户 m00527，2026-11-26；将已被现行取代的逐轮历史真迁入归档，现行仅留一行结论与入口链接。","source":"plan.md#334-用户已准唯一horizon替换候选2026-11-09","source_sha256":"d446d5c5e2e7604e4091648be58da9d7729c01f0c1813fecb7e962a57e5641ed","version":2} -->
<!-- specs-archive-body: horizon-replacement-candidate-history -->
```text
<details>
<summary>已被 §3.3.8（同Horizon 唯一 FP16 派生候选）取代 —— 历史候选，默认折叠；完整失败证据与授权原文保留于此</summary>

- **授权与失败来源**：沿[唯一授权记录](<../../.specify/memory/authorization.md#007-mature-retrieval-integration-20261109>)，BGE-base批1代表性热rank50为7.5945567秒、唯一批4为10.2294725秒；后者峰值虽未突破原2GiB硬限，却没有可用收益，未采用且不再网格。用户已明确批准只将其替换为`Horizon-Labs/multilingual-reranker-small`作者官方量化图，revision `23139fec6f1f448cdf89a5ac2d2c6bf5e8c7b398`、`onnx/model_quantized.onnx`、268407694B／SHA256 `f913154682468bfe92d6a7e02ed4e994e548c112fddc74452b573b17c949046e`；tokenizer34363439B／SHA256 `7925f638b5444897efe3b4608eed56c1652f0ed39c2662c8302de1bc264c6088`。约303MB公开资产私有准备，不现场量化、下载FP32或同时并驻旧新reranker，不自动追加另一候选；保作者Apache-2.0和NOTICE内上游mmBERT MIT版权许可。上游性能／量化比较不代本机数值、质量或时延证据。
- **最小成熟适配**：仍直接调用FastEmbed0.9.1的`CustomTextCrossEncoder`／`load_tokenizer`／`rerank`，不复制tokenize、前向、分块、融合或排序；不装第二框架，不升级原33wheel／numpy1.26.4／ORT1.23.2／tokenizers0.22.1。模型的输入`input_ids`、`attention_mask`与单logit输出按真实ONNX接口核，不安装Torch／Transformers作生产推理。唯一预定batch为**1**，旨在保既有硬限和建立该不同模型的真实资格，非继续旧BGE批量网格；CPU1／SEQUENTIAL／no-spin／local-only／固定私有root及同Session reuse保，资产缺失不得联网补齐。独立完整pairguard继续覆盖query、全passage和special tokens；项目外界仍512总tokens。当前固定原件的序列化Tokenizer是384／OnlySecond／Right／stride0，配置却声明model_max_length8192，训练长度384与README示例512也须区分。FastEmbed实际加载器会按config重置为8192且默认LongestFirst，不能默认为保留原序列化语义；因此本候选固定采用更保守的**完整pair384**，在库创建之后仅以公开`enable_truncation(max_length=384, stride=0, strategy='only_second', direction='right')`明确核设置，同库另建guard后`no_truncation`／`no_padding`，先确认全pair≤384才推理，故实际不能发生隐式截断。保原配套JSON不改、不手写Tokenizer。模板为bos2＋A＋eos1＋B＋eos1、type-id全0、pad0／右侧动态最长；Tokenizer JSON的mask4 special=true而config decoder标false、config cls-id1与模板bos／cls2差异照录，须以库实际I64数组和独立原生oracle验证，不能凭字段猜id或静默改原件。其tokenizer已大于旧32MiB资产界，**只给该固定SHA且精确34363439B的tokenizer建立独立资产大小门**，原正式输入32MiB／原50000chunks／2048scalar／8192B／256-overflow32等业务及分块界不动。Native截断、padding和special-token语义由成熟库处理，必要公开API配置须显式核前后，不修改site-packages。
- **身份与唯一owner**：新模型文件、完整配套、LICENSE／NOTICE均按固定rev与实际SHA闭集进入唯一依赖lock、Inputs与原pins；33wheel闭包仍原精确集合，不删旧失败产物或接管unknown根。只改变reranker资产／alias、模型集复合digest、完整配置及package身份，保Granite图、Tokenizer、直接Encoding、rawCLS/L2数学、USearch允许矩阵和Host正式内容／版本／引用／访问权。旧BGE批1／批4及旧LF tuple均不能冒兼容，当前正式事实保留不等于旧索引兼容；需原NEW操作／明确派生及原ExpectedManifest CAS，不重派旧intent。该组件仍无docstore／ACL／原操作历史owner，两个ORT Session属于一个原实体／进程／allocation和原单worker2GiB／安装同账，不能给组件另分预算或建池。
- **验证与停止条件**：先在无模型阶段核实际字节、许可、完整pair／padding边界、配置反证和旧绑定负控；再用既有预冻结合成小例及同50长pair原observer／原Job核ABI、原始有限score、真实前向与原Wait／三EOF／首Close、CPU和内存，不能重用socket类替换型观察器。当前raw-logit strict>0、候选50、0..limit最多5及五个合成literal均不反调；不同模型不要求伪造旧分数相同，也不以finite／公开benchmark签相关性。满足必要子资格后必须继续原生→Apply／版本→明确派生→当前允许集合的真实相关Evidence→Query/Resolve独立消费者→重开，再原冻结25／30完整主门；原10秒一次期限、完整冷首次P95≤3秒、各格式9/10、整体相关80%、引用100%、安全零泄漏、原未知与物理尾、单worker2GiB和安装同账全保。若该唯一替换仍不满足准入，保失败证据，不自动改另一模型／batch／阈值或放宽门。主门未过不转FAISS。
- **阶段与复核**：本次仅为已批准模型边界内的最小技术调整，依原T011–T015、T022、T028和V001／V009–V010／V013／V016承接，不生成新业务规格／任务编号／进度owner。原INV01–21及VI／VII无豁免：来源与引用事实不变、允许集先于算法、帧／绑定和末屏障不减、退出与unknown不洗、原冷时钟和资源门不减；只读分析后再写生产适配。当前Horizon九项固定资产／33库闭包已核；独立原Job的50条长pair已实际通过模板／I64输入／原序raw F32与成熟库输出逐位核对及原Wait、三EOF、11首Close，但first-CE-cold为15.1241346秒、同CE热rank为11.0544807秒，不满足原性能准入，也不是Host P95或质量。独立公开短SRT第一Query仍409，不能把它直接归于50长pair成本。新全新单源原Go路径先复现CLI仍引用已移除的BGE_REVISION；两项CLI正反测试真实报NameError后仅改为HORIZON_REVISION，原20项stdlib已绿，模型／阈值／超时未改。随后原Query仍4.5296168秒失败，原Session观察为已派发2帧、ready且无pending／failure，未获得原进程退出证据。现有27段collector的NativeExchange只覆盖one-shot，Session零样本不能冒未发帧或零耗时；尚未恢复该业务拒绝的具体异常。下一仅执行原已冻结五项短输入组件资格，保原断言与原Job／原尾，以区分模型/API异常和选择质量；不追加模型、批网格或盲跑full。原完整主门、安装同账及真实公开重开仍未过，不以用户批准、文件或私有模型运行称采用。

</details>

```
<!-- /specs-archive-body: horizon-replacement-candidate-history -->

- [horizon-four-thread-history](<#horizon-four-thread-history>)

<a id="horizon-four-thread-history"></a>
## 归档单元：horizon-four-thread-history

[原位置](<plan.md#horizon-four-thread-candidate>) · [现行入口](<plan.md#horizon-four-thread-candidate>)

<!-- specs-archive-unit: {"archived":"2026-11-26","body_sha256":"5544784dc1457b81d95bc147384a2534963c19fa6b60c8dda4e48528a9327bfa","current":"plan.md#horizon-four-thread-candidate","id":"horizon-four-thread-history","reason":"另有批准：用户 m00527，2026-11-26；将已被现行取代的逐轮历史真迁入归档，现行仅留一行结论与入口链接。","source":"plan.md#horizon-four-thread-candidate","source_sha256":"5544784dc1457b81d95bc147384a2534963c19fa6b60c8dda4e48528a9327bfa","version":2} -->
<!-- specs-archive-body: horizon-four-thread-history -->
```text
<details>
<summary>已被 §3.3.7 GPU 候选与 §3.3.8 FP16 派生候选取代 —— 历史候选（多核 CPU 有收益但 Q-P01 10 秒主门失败），默认折叠；完整证据保留</summary>

依[本次直接计算配置授权](<../../.specify/memory/authorization.md#007-horizon-fixed-four-threads-20261110>)仅取代上述旧单核阶段的Horizon线程假设；不是另换模型／批量、重开产品定位或追加参数网格。本次授权前的单核原25／30试验已经完成摄入和两区派生，但Q-P01在10.0043028秒HTTP409；既有完整50长pair的热重排11.0544807秒自身已越过整请求预算，继续无变化full无意义。原失败与所有未证尾保留，以下资格不是主门通过。

- **唯一计算配置**：同一FastEmbed0.9.1／Horizon官方量化图、50候选、完整384pair、batch1、parallel workers0、CPUExecutionProvider与原Session；仅Horizon ORT intra-op=4，inter-op=1、SEQUENTIAL／no-spin，Granite embedding和USearch原线程1不变。不增加worker／模型副本／新依赖或GPU，不改Tokenizer、数组、模型／分块、raw score0或选择政策。原Job仍单worker2GiB、原allocation／installation账和取消／原Wait-EOF-首Close不变。
- **实际CPU而非参数假设**：已核原Native Job只设PROCESS_MEMORY及KILL_ON_JOB_CLOSE，共享process primitive无CPU rate／affinity或线程环境限制；不为本候选改共享启动／环境透传。实际执行仍读原process可用affinity、Job CPU限制、ORT SessionOptions和rank阶段进程user/kernel CPU时间与墙钟；参数4、进程线程数或单个CPU峰值都不冒取得四核。若实际约束不给多核或成本无收益，明确否定此候选，不自动提高线程／改批量。原capacity按原实体／claim计数，不发明第二CPU账或把同producer伪分四个资源对象；必要资源声明须核原字段并局部协调，不能伪造共享门。
- **精确绑定**：在原configuration固定Horizon intra/inter／execution／spinning计算政策，worker和完整配置形成新package／configuration；模型文件／ModelSet不变不等于运行绑定兼容，原单核配置／manifest必须拒。仍通过NEW明确派生和ExpectedManifest CAS；不因线程变化重解析未变来源、改历史引用、接管旧unknown或重派旧key。原008主provider工件、无业务prepare和status的已交子范围仍有效于其原tuple，新候选若推进必须给新精确工件及资格，不能覆盖旧资格或假沿用。
- **一次有判别力的验证然后原主门**：复用原已冻结50完整长度代表输入及原成熟库／observer，不重LF、holdout、页标签、资产准备或UTF-8修复。核完整ids/mask／所有key原序raw F32、数值差及阈值／顺序变化，不先放宽容差；原50次实际前向及同worker两Session、不创建副本、实际CPU／峰值／原全部物理尾。复用原公共Host／真实正式来源路径测冷首次、热请求和真实端到端成本，组件或短输入通过不能代原质量／P95。存在真实可行性后直接原25份／30题；保每类9/10、相关80%、引用100%、完整冷首P95≤3秒、10秒请求、权限／unknown及安装同账；无收益即否定，不重无变化full或继续网格。
- **原义务与阶段**：仅同步原T011–T015／T021–T022／T026–T030和V001／V009–V010／V013／V016；原ID／Owner／依赖／checkbox及INV01–21／VI／VII不改。tasks增量和只读analyze后实施；下一反馈只报告改变的计算假设、真实Host成本与质量、关闭的原承诺和剩余缺口，原主门后才FAISS。
- **本候选实证结论**：原完整长50输入实测Horizon4／1、热进程CPU／壁钟比3.33，数值／排序／阈值符号不变且原物理尾已知；多核确有收益，不应写成未获得并行。随后原公开25／30主门仍在首Q-P01的原10秒边界失败，未取得完整质量或P95结果。因而该唯一候选尚不具原业务主门可采用性，不继续增加线程、批量、缩候选、改阈值或无变化重跑；重要计算边界若再改变须另有直接授权。组件多核收益本身不授新资格；随后按用户交接要求冻结的当前CPU4 tuple另已通过原零业务prepare／publication，只按该精确工件保留，与原业务主门不通过分轴陈述。准确成本、输入、现场及未闭承诺见原[tasks当前交接与主门结果](<tasks.md#008-handoff-current>)。

</details>

```
<!-- /specs-archive-body: horizon-four-thread-history -->

- [horizon-single-gpu-history](<#horizon-single-gpu-history>)

<a id="horizon-single-gpu-history"></a>
## 归档单元：horizon-single-gpu-history

[原位置](<plan.md#horizon-single-gpu-candidate>) · [现行入口](<plan.md#horizon-single-gpu-candidate>)

<!-- specs-archive-unit: {"archived":"2026-11-26","body_sha256":"2f6c367139b0fc239cffe8cbb083f35bb7f13b4c68d714c298b85599bc5bb2fd","current":"plan.md#horizon-single-gpu-candidate","id":"horizon-single-gpu-history","reason":"另有批准：用户 m00527，2026-11-26；将已被现行取代的逐轮历史真迁入归档，现行仅留一行结论与入口链接。","source":"plan.md#horizon-single-gpu-candidate","source_sha256":"2f6c367139b0fc239cffe8cbb083f35bb7f13b4c68d714c298b85599bc5bb2fd","version":2} -->
<!-- specs-archive-body: horizon-single-gpu-history -->
```text
<details>
<summary>已被 §3.3.8（同Horizon 唯一 FP16 派生候选）取代 —— 历史候选（官方 FP32 GPU 初始化 bad allocation，资格未过），默认折叠；完整证据保留</summary>

依[用户后续GPU授权](<../../.specify/memory/authorization.md#007-horizon-single-gpu-candidate-20261110>)只取代上节“不启GPU／新FP32图”边界，不把四线程的真实收益抹为零，也不把其10秒首请求失败改成已取得质量／P95。此候选保持Horizon模型族、Granite与当前语义政策；重要模型或预算若再改变仍需直接决策。

- **一条成熟执行闭包**：同Horizon固定revision的官方FP32 ONNX图（563099934B，`dfc9f8faff4f8fdff033a20692d0b20807b1d3dd842106ebe01da315fa127f63`），只取官方ORT-GPU 1.23.2与FastEmbed-GPU 0.9.1及其必要CUDA／cuDNN运行闭包。两FastEmbed发行的81个算法成员已按官方wheel逐项相同；GPU发行的依赖身份必须如实用`onnxruntime-gpu`，不装CPU包伪报依赖。ORT该Windows发行内建记录CUDA12.2.128／cuDNN9，不把官网今天的版本表冒该wheel构建；拟私有CUDA12.8／cuDNN9运行库对Blackwell的实际可用性仍须首个真实资格，不预称兼容，不自动升级ORT／换图试网格。
- **私有分支，不覆盖原CPU**：沿原唯一依赖锁与prepare工具增加显式GPU运行分支及独立安装目录，原33版本／文件SHA与CPU目录不重装、不旁装GPU包，也不在同目录并装两种ORT／FastEmbed。GPU分支每个wheel／必需DLL／许可／模型均精确固定来源、size与SHA；只安装明确运行成员，不落静态开发库。CUDA存在超过旧512MiB成员／1GiB归档展开限制的事实时，必须以固定GPU归档和精确成员声明限定预算／排除开发件，不能整体放宽原CPU归档验证器。锁或worker字节变化的实际包身份照实绑定，不冒旧CPU manifest兼容。
- **单进程真实GPU执行**：同原实体／allocation／Job内保Granite CPU1／USearch1，Horizon使用CUDA EP、原4／1及SEQUENTIAL／no-spin、batch1／parallel workers0，不加worker或模型副本。provider列表、设备存在或CPU占用降低不单独证明CUDA执行；资格必须取得原实际前向／节点provider证据，核心重排张量计算确在GPU，不能静默全CPU fallback。shape等必要主机操作如存在应明确分轴，不伪称全部节点GPU。
- **内存与原资源尾**：原Host单worker2GiB硬限、原实体安装同账及Stop／原Wait-EOF-首次Close不变，不造GPU资源池。此唯一候选先以4GiB设备显存作为严格观察上界，CUDA `gpu_mem_limit`仅arena约束，不冒worker总显存硬限；必须核按PID及设备的有效总显存／活动观测，WDDM N/A、全卡用量或不可归属峰不能签该门。实际超过或无法证明则不升级资格、不自动扩大；新增device观察对象也必须有真实已知尾，不以GC或PID消失替代其首Close。
- **同一候选的初始化顺序纠正**：原生加载Horizon FP32时已实见bad allocation；异常当时原Job进程硬限2147483648字节、提交峰2066960384字节，而系统仍有5074374656字节可用提交量。先验证共驻加载瞬峰这一可判别假设，不扩大预算或换图／ORT选项：仅GPU技术prepare与首个非空、输入／索引哈希已核的query，先通过同一个成熟FastEmbed对象初始化Horizon，再初始化Granite；原CPU、parse／build与空允许集不预载Horizon。不增加Session／副本，不提前到独立请求或资格之外预热；两个模型仍同原实体／Job保留并按原尾退出。整个初始化留在原技术调用及首个真实查询冷时钟，CPU／GPU原算法、pair和结果政策不变。新worker包与显式初始化顺序配置绑定，旧GPU配置／工件不冒兼容；先顺序及失败封闭单测，再原2GiB零业务native确认，成立后才续冻结长50／Host／原25／30。
- **原输入与冷时钟不变**：50候选、完整384pair、score0及0..limit最多5、原查询10秒和完整冷首次P95≤3秒／全部质量安全门保。FP32与旧量化数值差、阈值符号与顺序变化如实记录，不回调阈值或按已看题调参。CUDA加载、driver／context／JIT与原CPU分段都计入该有界实际闭环和Host冷首次，不预热排除；必要driver缓存仅落原受控workdir／项目私有目录、不写用户全局缓存，不以缓存主线代功能。
- **精确身份与实施顺序**：新增显式GPU计算profile／runtime／依赖分支、FP32 ModelSet／配置／package／真实工件，旧CPU及量化manifest均不可直接映射，仍NEW明确派生和CAS；原Native／session2业务契约及公开Query／Resolve／status不因设备扩公开旁路。原plan／稳定tasks／受影响只读分析后实施；先原零业务prepare资格，再同原冻结长50输入与真实Host成本，有可行性直接原公开25／30，主门后才FAISS。008旧tuple的已交资格保原事实，新GPU必须新精确工件及资格；不得以工件、设备或短输入演示签主门。旧unknown现场不操作、不重派，未变摄入／来源／引用／UTF-8等按实际差集复用。

GPU资产及精确文件闭包已准备核验，原factory消费通过。上述顺序修正的纯顺序／失败封闭及配置反证已过，但原2GiB零业务native复验仍rejected／SQL failed；原Wait、双EOF、首次Close正证不等于准备成功。新原Job异常显示Granite尚未初始化时，Horizon自身已在Session初始化报bad allocation，提交峰1797599232字节／硬限2147483648字节、系统剩余提交5115359232字节；较低的已观察峰不证明失败分配能满足，也不证明该顺序方案可用。故本唯一官方FP32 GPU候选目前没有CUDA前向／显存／长50／Host质量或性能资格，不续盲主门、改预算或试ORT参数网格。实际日志及当前未闭门归原[tasks交接进度](<tasks.md#008-handoff-current>)；精确版本／文件摘要仍只归原依赖锁。另核官方同revision未提供现成FP16，未转换图或安装新转换依赖；任何精度或模型制品变更须先取得重要选择授权，不在此倒填批准。

</details>

```
<!-- /specs-archive-body: horizon-single-gpu-history -->
