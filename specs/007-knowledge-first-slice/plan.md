# Knowledge首片设计与选型

**日期**：2026-11-07。**阶段**：设计已形成、原T001–T036实施进行中；不因此签实现、集成或业务验收通过。需求唯一owner：[规格](<spec.md>)；权限唯一owner：[当前实施授权](<../../.specify/memory/authorization.md#007-implementation-20261107>)，承接[原精确规格批准](<../../.specify/memory/authorization.md#007-spec-approved-document-design-20261107>)。本文件承载必要研究及实际设计差异，不另建同内容research、schema或状态报告；实际进度与运行证据只回[原tasks](<tasks.md>)，未证门仍unverified。

## Workbench 当前工作区来源清单

[现行授权](<../../.specify/memory/authorization.md#knowledge-source-reader-and-fp16-cast-20261124>)沿原 `workspace.read` 和正式来源 GET。游标采用本页最后一个实际可见来源的 UUID，并且仅在后续仍有可见项时返回。原 owner 检查关联及当前权，`retrieval-disabled` 使用同一作用域读取正式元数据，`deleted` 返回墓碑。单页最多检查 10,000 个原始候选并进行一次结束探测，完整正式响应上限 64 MiB。

Host 在扫描前观察保留 owner 上的正式工作区修订、打开纪元与调查状态，并在序列化后、开始发送前再次检查。发生已确认的正式写入时，丢弃此前准备的页面并沿用 `409 STALE_HANDLE`。每页独立授权和验证，分页游标只表示当前位置。受信 Native 按[原客户端消费设计](<../003-m6-client-integration/design/protocol-consumption.md#workbench-consumer>)投影稳定标识、版本、状态和游标。

## 1. 输入与终点

- 获批输入是65,652字节的规格，SHA-256 `DF5F4C38D41B8D4ABC4312E710FDD08A90392F84D14C4ED74EDD37BBD3A0939B`。批准／阶段注记后当前规格为66,101字节、SHA-256 `E2E791BE02854B229F3C9AB62FDBE59E3D01B630E51134E7206606FEDEEB2D70`；不是另一次业务范围批准，也不以新hash替代原批准对象。
- 保留6US／31FR／12SC：本区业务语义找证据；原生文字层PDF、XLSX、SRT和VTT；Host正式来源／内容结构／版本／引用／当前权；明确派生、诚实unknown与独立重开；先主实现完整闭环，再第二种不同真实检索实现。关键词只能是以后实际需要时的辅助，不是本次语义目标的替代。
- 主方案：Go模块化单体继续拥有业务与SQLite；Excelize和go-astisub作窄来源适配，pypdf作PDF窄worker；本地多语Embedding＋USearch原生exact检索，第二实现使用FAISS CPU。Python只承载受控解析／数值计算，不起HTTP服务，不写工作区数据库，不持授权与秘密，不另造池／registry。
- 原文档批次只形成设计、任务及只读一致性分析，未下载／安装依赖、模型或DLL，也未运行原生来源或模型。2026-11-07 15:20用户另行授权当前完整实施与冻结公开资产准备；以下选定版本及未验风险继续有效，是否本机实际准备、集成和验收只认原tasks的真实证据，不把文档或公开元数据当作通过。真实资料、秘密读取、业务外发、费用及全局安装仍未获授权。

## 2. 技术背景与研究结论

### 2.1 宿主与复用基线

[现行开发入口](<../../docs/development.md#构建开发入口须先具备本地环境>)固定Windows amd64、直连NTFS、Go1.27.2、SQLite3.53.4及兼容输入；沿原runner，保持CGO_ENABLED=0，不为向量库改Go构建profile。当前[模块](<../../go.mod>)声明modernc.org/sqlite v1.60.1。业务迁移、原生锁及正式提交仍归原owner。

仓内只读核证的边界如下，代码存在不等于Knowledge已经接通或相应验收通过：

| 现行接缝 | 已核事实 | 本片不得冒认的部分 |
| --- | --- | --- |
| [Scope／TextFacts](<../../internal/workspace/model.go#L21-L25>) | 稳定安装／租户／区身份；TextFacts是正式文本读取接口而非权限接口 | 不能只靠TextFacts获得源ACL；未证明能表示完整表格、PDF页、媒体时间 |
| [资源预览](<../../internal/workspace/resource_preview.go#L75-L100>)、[候选](<../../internal/workspace/preview.go#L22-L30>) | 原候选有基线、输入摘要、epoch和有效期；现有目标为create/update resource | 结构化Knowledge内容与来源状态需原owner增量，不另写一套Apply |
| [正式提交准入](<../../internal/storage/sqlite/commit_gate.go#L41>) | 正式admission及unknown调查已有owner | 不能由worker、重开或HTTP重试铸造新正式提交权 |
| [安装配额](<../../internal/installation/operation_capacity.go#L15-L36>)、[资源引用](<../../internal/workspace/reservation.go#L100-L126>) | 请求／交付及原生保留引用共用原allocation | 不是非Agent持续模型worker已接入统一实体预算的证据 |
| [原注册投影](<../../internal/installation/runtime_registry_windows.go#L21-L35>)、[Cordis入口](<../../runtimes/agent-js/registry.mjs#L1>) | 单Cordis原注册owner，Go只是确认投影 | 现有AgentRuntime／Run帧不是Knowledge通用协议；不得另建tuple-map registry |
| [生命周期](<../../internal/workspace/lifecycle.go#L18-L36>) | closed/opening/open/draining/unknown与实际排空分离 | context取消、进程Stop调用或UI结束不证明原尾已结束 |

### 2.2 接纳的成熟组件

以下均为2026-11-07官方公开文档／固定源码研究，不是运行结果。未来受控准备必须锁定所有传递依赖、构建物／DLL／模型字节和许可证；不存在运行时pip、go get、conda安装、模型下载或缺包自动fallback。

| 层 | 选定版本与官方依据 | 接纳理由及限制 |
| --- | --- | --- |
| XLSX | `github.com/xuri/excelize/v2@v2.11.1`；[release](<https://github.com/qax-os/excelize/releases/tag/v2.11.1>)、[go.mod](<https://raw.githubusercontent.com/qax-os/excelize/v2.11.1/go.mod>)、[BSD-3-Clause](<https://raw.githubusercontent.com/qax-os/excelize/v2.11.1/LICENSE>) | 纯Go、多sheet／单元格／公式读取，Go下限1.26.0符合宿主声明。仓库重定向qax-os不改变module路径。该新发行仍须实际构建及结构负例；不默认增加openpyxl第二解析器 |
| SRT／VTT | `github.com/asticode/go-astisub@v0.45.0`，tag commit `7671e72e9d47287d6f8ded80a004560b63a2ead5`；[固定API](<https://pkg.go.dev/github.com/asticode/go-astisub@v0.45.0>)、[MIT](<https://raw.githubusercontent.com/asticode/go-astisub/v0.45.0/LICENSE>) | 同一库处理两字幕格式；v0不称v1稳定API。保原始字节，不能信任Item.Index作跨版本身份或把parse成功当完整读取 |
| PDF | `pypdf==7.0.0`；[release](<https://github.com/py-pdf/pypdf/releases/tag/7.0.0>)、[依赖／Python下限](<https://raw.githubusercontent.com/py-pdf/pypdf/7.0.0/pyproject.toml>)、[BSD-3-Clause](<https://raw.githubusercontent.com/py-pdf/pypdf/7.0.0/LICENSE>)、[逐页提取限制](<https://pypdf.readthedocs.io/en/7.0.0/user/extract-text.html>) | 基础包即可逐页提取，不装OCR／图像／crypto/full extras；Python>=3.10。选择Python3.12执行profile，具体补丁与发行字节在准备时固定；新major并未在Host实测 |
| 本地语义 | `intfloat/multilingual-e5-small`＋ONNX Runtime CPU `1.23.2`、`tokenizers==0.22.1`；[模型卡](<https://huggingface.co/intfloat/multilingual-e5-small>)、[ORT发行](<https://pypi.org/project/onnxruntime/1.23.2/>)、[tokenizers发行](<https://pypi.org/project/tokenizers/0.22.1/>) | 真实多语向量而非关键词占位；CPU本地，不用LLM生成。模型、tokenizer、ONNX与预处理必须成一个精确manifest，不能只锁模型名；固定revision及工件元数据见§3.3。完整资产绑定及Windows实测是未来准备门 |
| 主检索 | `usearch==2.19.3`；[版本发行](<https://pypi.org/project/usearch/2.19.3/>)、[官方接口](<https://github.com/unum-cloud/usearch/tree/v2.19.3>) | 有CPython3.12 Windows amd64 wheel；取当前允许键的向量后调用原生SIMD exact检索。Python Index.search没有filter参数，不伪造该能力；Go binding需cgo且功能不齐，不纳入本次CGO0宿主 |
| 第二检索 | FAISS CPU `1.12.0`；[固定安装说明](<https://github.com/facebookresearch/faiss/blob/v1.12.0/INSTALL.md>)、[固定源](<https://github.com/facebookresearch/faiss/tree/v1.12.0>)、[MIT](<https://github.com/facebookresearch/faiss/blob/v1.12.0/LICENSE>) | 不同真实引擎，以IndexFlatIP和允许集合selector搜索。官方有Windows x86-64 CPU conda发行；不声称任意pip轮子即官方Windows可用。需锁conda构建／DLL并经受控准备，不先引入GPU |

USearch2.19.3公开CPython3.12／win_amd64 wheel SHA-256为`d5e02ca224a04d9b7682a66aa7042d27665ef4c288df6f97f3336e0d493dd2e9`；这是公开发行元数据，不是已下载文件的本机校验。USearch为Apache-2.0、ORT为MIT、tokenizers为Apache-2.0；仍需随实际交付保留各许可证、notice与传递依赖清单。模型内容许可与本地资产清单单独核，不将组件许可证当业务资料版权或访问权。

### 2.3 未采用的方案与决策依据

- 不整套部署Dify／RAGFlow／AnythingLLM，不引其第二内容库、账户／权限或后台队列。保留[规格中的比较](<spec.md#63-成熟项目比较与接纳边界>)，没有把人气当兼容证据。
- 不为一个三格式摄入闭环引入完整LlamaIndex／Haystack编排、docstore或默认遥测；复用成熟解析、tokenizer与检索库，Host薄层只做领域结构、版本定位、准入及证据核验。Eino Retriever接口并不证明本地存储／ACL已交付，故本片不依赖Agent运行内核。
- Bleve全文能力不能单独证明异措辞语义门；不增加一个本批不需要的全文层／向量服务。先以真实本地多语Embedding完成同一质量门，不预先加reranker／云模型或以失败后降格词面检索兜底。
- hnswlib0.8.0有Python filter但PyPI仅sdist，Windows官方CI不等于已有wheel；不为第二实现再造轮子流水线。FAISS官方Windows CPU发行的准备成本显式保留，不误称不支持Windows。
- 不默认使用AGPL／商业双许可PyMuPDF或需商业许可的UniPDF；不因“小进程”声称许可证义务消失。Go原生PDF可作以后独立替换候选，本批不为“全Go”承诺未经核证的中文及定位能力。

## 3. 组件边界与正式数据

### 3.1 四条边界

1. **来源适配**：仅读取Host授予的确切原始对象快照或当前正式业务表示，输出有界的结构化候选／定位解释与provenance；不访问任意URL／路径、不写正式库、不持ACL。与检索实现独立绑定。
2. **Host正式内容**：沿现有工作区数据库／不可变对象／提交owner，保存来源、不可变版本、结构单元、业务／媒体关联和引用锚点。不是把所有格式压成一个纯文本字段；已有未变正式表示只读复用，不重复导入／Apply。
3. **派生索引**：原正式版本产生的chunk、向量、后端文件和manifest只作可重建投影；不存第二份可独立修改的正式正文／ACL。它们不能反向恢复正式来源或批准候选。
4. **检索插件**：只从本次当前允许集合检索，返回有界候选键／分数，不返回“正式事实”。Host回正式内容核片段、引用、状态及当前权后才交付。公共消费者只依Host契约。

### 3.2 正式实体与位置

下表为原owner内的领域增量，不是第二schema文件或独立数据库。实际SQL迁移编号在原schema序列接纳时分配，不复用过期序号；当前业务目录格式及schema分别版本化，旧identity-only格式不自动升级或补表。

| 实体 | 最小事实与约束 |
| --- | --- |
| 来源 | scoped稳定sourceId；kind为pdf-text／xlsx／srt／vtt／已有正式业务表示；原业务resource／version引用或输入对象绑定；当前版本、revision、active／retrieval-disabled／deleted；路径／标题不作身份，同hash不合并来源或权 |
| 来源版本 | 不可变versionId、输入对象digest／长度、实际来源适配器及解释配置、内容／结构digest、正式提交关联；更新换新版本，旧版本保留，不原地改定位 |
| 内容单元 | 版本内稳定unitId、类型、正式提取文本及结构；PDF页、sheet及表头—行／cell、字幕cue及时间均保留。正式文本与结构属于原数据库，不靠检索库docstore；不可变原始PDF／XLSX／字幕仍在原对象机制 |
| 业务／媒体关联 | 原owner稳定身份与明确版本、关系类型及必要快照；SKU等来自表格列映射，非所有来源通用必填。媒体关系显式指定，不按同名文件猜。此表不接管商品／订单／媒体主库 |
| 引用锚点 | 内容Apply时由Host创建、绑定sourceId／versionId／unitId及类型化原位置；查询只返回锚点＋核过的片段区间，不因读操作再创建正式事实。成果要持久保存引用仍由成果原owner提交 |
| 派生意图／操作 | 原operationId、actor／scope／open epoch、正式基线与集合摘要、用户明确派生选择、精确实现绑定、阶段与结果；正式内容提交与派生意图可同事务记录，但执行／发布另记 |
| 派生代manifest | generationId、来源版本集合／chunk映射digest、模型空间／后端格式／配置、原操作与原生owner关联、构建／发布／物理尾状态；是Host的投影管理事实，不是第三方注册表 |

定位统一使用来源＋版本＋正式锚点；类型化payload如下：

- PDF：1-based实际pageOrdinal、可选pageLabel、该页正式提取文本中的Unicode scalar半开区间与quoteDigest。回核同一原PDF页；不是文件字节offset或可信像素框，不把派生段落当PDF原生语义结构。无法可靠核原页则拒绝／不可解析，不以LLM补字。
- XLSX：原工作簿版本、sheet名／版本内sheet标识、A1行／cell范围、列名—值关系及必要领域标识快照；保raw／display／type／formula与merge关系。重排是新版本，旧引用不跳到新行；重复／空SKU不是身份冲突的自动合并依据。
- SRT／VTT：原字幕版本、版本内cue occurrence（不以任意cue字符串ID或Item.Index作主键）、起止毫秒、精确提取文本及原cue定位；关联媒体resourceId／version和显式时间基准。保VTT timestamp map；未支持的非恒等映射明确拒绝，不悄悄偏移。不读原音视频，不声称理解画面。
- 文本区间与hash以正式保存的UTF-8文本及明确换行规则核验，不混用Go字节、Python codepoint和JS UTF-16索引。公开位置单位在唯一契约固定；插件offset／highlight仅是候选线索。

### 3.3 语义规范化与向量空间

来源适配先形成可预览正式结构，检索侧再派生。PDF按页内可追溯文本窗；XLSX按保表头和cell关系的行／单元组；字幕按保每cue原区间的相邻组。只做薄的来源边界分组，tokenization复用成熟tokenizers；分组、重叠与检索模板进入精确配置。不能为召回在正式正文中编造解释或把跨对象／跨版本内容拼成一个证据。

初始已实现模型为多语E5 small、384维（原完整负载失败与未采用结论见[原tasks](<tasks.md>)；唯一新增候选见§3.3.1）；按[固定模型卡](<https://huggingface.co/intfloat/multilingual-e5-small/blob/614241f622f53c4eeff9890bdc4f31cfecc418b3/README.md>)口径对查询加`query: `、证据加`passage: `（中文同样），attention-mask mean pooling及L2归一化。每次输入不超过模型512-token总限制，包含prefix／special tokens；本片初始chunk预算256 tokens、最多32-token重叠，附加表头／定位模板计入预算，超长行／cue拆分仍映回原单元。不静默截掉剩余正文。模型变更、tokenizer／prefix／池化／量化变化均改变空间绑定，不用“同维度”宣称兼容，也不把cos≥0.8说成相关率80%。

固定模型repo revision为`614241f622f53c4eeff9890bdc4f31cfecc418b3`、模型卡MIT。采用该owner同revision的官方FP32 ONNX，不在运行时自行转换／量化；[工件元数据](<https://huggingface.co/api/models/intfloat/multilingual-e5-small/tree/614241f622f53c4eeff9890bdc4f31cfecc418b3/onnx>)给出`onnx/model.onnx` 470,268,510字节、SHA-256 `ca456c06b3a9505ddfd9131408916dd79290368331e7d76bb621f1cba6bc8665`，同目录`tokenizer.json` 17,082,730字节、SHA-256 `0b44a9d7b51c3c62626640cda0e2c2f70fdacdc25bbbd68038369d14ebdf4c39`。这只是公开元数据核证，未下载或检查大工件本体。config、tokenizer_config、special_tokens_map及实际图IO亦须在下一批准备清单逐字节绑定，未齐不得启动；核输出是否已经pool，严禁重复池化。以同revision验证本地tokenizer的padding／special tokens、mask与参考口径一致，不盲配PAD=id0，不引torch／transformers作默认运行依赖。

选CPUExecutionProvider、单线程原生检索、受限CPU推理；不选云Embedding或生成模型。USearch显式F32（不放任硬件自动BF16／F16）；两库共享numpy暂选1.26.4，完整解依赖与ABI仍须准备时证明。FAISS选官方pytorch `win-64/faiss-cpu-1.12.0-py3.12_h2e52968_0_cpu.conda`，公开SHA-256 `2b4717d1945df7f847e4cff6b74f5da0d6ba0840f5a5f31af5c05f76c4cc2e27`；对应libfaiss build公开SHA-256 `7b406126e47c579ee16a1b44bc3a0d166fba1a7bd040aa803544353ae5fc9825`（[官方包](<https://api.anaconda.org/package/pytorch/faiss-cpu>)、[libfaiss](<https://api.anaconda.org/package/pytorch/libfaiss>)）。Python3.12具体补丁、MKL2023.1.0、VC运行时与所有传递包／DLL／再分发条件未锁齐，不称本机就绪。INT8／FP16或AVX512专用模型不自动替换FP32。

ONNX／tokenizer、模型revision／文件SHA／许可、CPU配置、依赖工件及wrapper契约整体锁定，准备门未过则unavailable。仅调用本地`Tokenizer.from_file`及经核清单的InferenceSession，不开trust_remote_code／from_pretrained、不在业务运行导出模型或下载权重。import前设置HF_HUB_OFFLINE、HF_HUB_DISABLE_TELEMETRY、HF_HUB_DISABLE_IMPLICIT_TOKEN与TOKENIZERS_PARALLELISM=false；ORT在建session前显式`disable_telemetry_events()`，HF离线不能代此开关（[固定隐私说明](<https://github.com/microsoft/onnxruntime/blob/v1.23.2/docs/Privacy.md>)）。实际零业务外发尚待未来合成环境观测，不以“本地”二字签收；传递依赖含hub等也纳入网络／缺件拒绝门。

### 3.3.1 唯一新增FP32候选与原主线技术修正（2026-11-08）

依据[本次精确授权](<../../.specify/memory/authorization.md#007-one-fp32-embedding-candidate-20261108>)：原完整负载及单问题绑定核证已否定“初始E5／当前表示即可满足本片质量与时延”的技术假设，未否定业务目标。仅新增`ibm-granite/granite-embedding-107m-multilingual`这一候选，原E5、旧失败及正式事实保留；不继续旧重排、不另加第二候选。以下是设计及固定资产的静态契约，不是实际runtime准入或采用通过。

- **精确来源／许可**：[IBM官方固定模型卡](<https://huggingface.co/ibm-granite/granite-embedding-107m-multilingual/blob/d6cffd338414d6a1c1f5decfad5fec62eebc90d5/README.md>)及[固定tree](<https://huggingface.co/api/models/ibm-granite/granite-embedding-107m-multilingual/tree/d6cffd338414d6a1c1f5decfad5fec62eebc90d5?recursive=true>)，revision `d6cffd338414d6a1c1f5decfad5fec62eebc90d5`；官方`model.onnx` 428,102,968字节，LFS SHA-256 `387e6f91dce3c651cb3dc06661d74fb1d3947f20ed9c3ecf49d2b3b77086b954`。模型卡明确Apache-2.0；HF仓无LICENSE文件，配套全文取[IBM官方固定LICENSE](<https://raw.githubusercontent.com/ibm-granite/granite-embedding-models/250b8522ad2a7ea0c1e26f089d3de212390f614b/LICENSE>)，不虚构HF路径或以代码许可单独代模型声明。
- **选择理由及未选项**：官方支持12语含中文，检索双塔、6层／384维／512总tokens；是与本片中英检索相称的既有成熟模型，文件比初始E5小，但不能由层数或磁盘大小推导3秒／2GiB通过。只读文档对照MiniLM多语句向量模型的SentenceTransformer上限为128，且偏句段相似，不能用其骨干512冒充无截断口径；不下载或试跑它。新候选仍非预定答案，确定的分块／表示／排序缺陷继续按实际根因修。
- **最小配套及准备**：只准备上述单ONNX、`tokenizer.json`、`config.json`、`tokenizer_config.json`、`special_tokens_map.json`、`sentence_bert_config.json`、`modules.json`、`1_Pooling/config.json`、原模型卡及许可全文。小文件先核固定revision的Git blob OID／长度，再冻结实际SHA-256；SHA1不冒充SHA256。`2_Normalize`只有无参数模块声明而无资产目录，不补文件；不取safetensors、sentencepiece兼容文件、量化图或安装新框架。候选准备记录落项目私有受控资产目录，只是本次字节冻结，不是第二正式内容／进度owner；全部原门过前不宣称采用或改正式默认清单。
- **原组件薄适配**：复用原ORT1.23.2 CPU、tokenizers0.22.1、numpy1.26.4及现有受控native工厂；不装torch／transformers／sentence-transformers，不开remote_code／在线模型加载。官方口径是裸文本、CLS后L2归一化，不沿用E5前缀／mean pooling。固定图的静态契约为IR8／opset16、仅`input_ids`与`attention_mask`的INT64双输入，F32双输出`logits[B,T,384]`与`894[B,384]`。只取前者`[:,0,:]`并图外L2一次；`894`是原token0经Gemm／Tanh的pooler，不代ST的raw CLS。实际浮点tensor为FP32且无external_data／F16／BF16／量化；这仍不代ORT实际加载或数值parity，源config的`torch_dtype=bfloat16`和文件大小也不代本体证明。分块仍覆盖原全部正文并保正式scalar映射，256／32预算及512总tokens含special；超限不得静默截剩余正文，右padding按原tokenizer的PAD=1与mask实核。
- **原Top5与完整结果口径**：沿原请求`limit`检索并核验全部返回证据，原30题仍以`limit=5`验每格式Top5命中及所有实际返回的整体相关率，不以Top1改善或原生分段耗时代替Top5相关率和Host完整P95。曾提出但尚未执行的候选固定cap1方案已撤回，相关配置／方法均不采用；不按SKU／问题ID／答案label筛选、事后删错或排除冷首次样本。只有具体实际结果证实需要改变切块／排序／加载时，才核成熟组件API与成本并最小修正；不先重写现成解析、tokenizer、ORT或向量计算组件。
- **一套原绑定与资源owner**：原operator-only本地配置显式选择这一个候选profile，公共请求仍不能传任意模型路径。原product工厂、worker与九字段binding纳入该实际模型／tokenizer／池化／prefix／配置；不新建加载平台、registry或池。每个实际worker只加载所选一个模型，候选执行不同时驻留旧E5；原CPU1、Job2GiB、30分钟、首Close／EOF／Wait和当前权全保，缺件／错型拒绝而不fallback。必要的查询表示或加载路径修正须由实际瓶颈证据驱动，不放宽冷首次样本。
- **新空间与保留义务**：即使同为384维，仍是新空间；原正式来源／版本／引用／历史不改，不自动Apply／重嵌旧操作。只由新明确操作生成独立新索引与manifest，严格绑定新模型／配置／后端；新旧向量／map不混用，同维旧索引须拒。替换沿原expectedManifest／唯一发布gate与CAS，unknown不重派，旧引用按正式owner回核，与索引兼容分开。
- **原门和交付顺序**：先单候选资产／FP32图／真实CPU ABI及原资源尾准入，再直接回原冻结25份／30题及三格式、相关率、引用、权限、安全和完整查询≤3秒；冷首次／重开首次不可排除。文档评分、单pair或warm native耗时不冒Host完整门。只有全部原门达到才采用并更新唯一正式清单，否则保结果不采用且不自动追加候选；Embedding改变不替代之后FAISS第二真实检索。受影响原任务与V按原tasks同步，不新建验收体系。

### 3.3.2 当前Granite检索纠偏增量（2026-11-08）

权限沿[本次有界技术纠偏](<../../.specify/memory/authorization.md#007-retrieval-correction-20261108>)。以下只修技术假设与实现，6US／31FR／12SC、原30题／标签／断言、Granite官方图及raw CLS＋L2、CPU1／2GiB／30分钟、冷首次和完整HTTP三秒均不变；已使用的单次完整25／30长程轮不由本节续签。研究继续归本文件，实际结果只回原tasks，不新建同内容research或证据owner。

**已改变下一动作的事实**：当前19项输入与原完整轮前后完全相同。对该轮已known关闭的alpha派生，只作单Q-P01的原生数值／映射诊断：原PDF字节→pypdf第2页→正式冻结unit→同manifest映射key6434／scalar[0,793)／193tokens一致，7511个允许键的SDK向量与保存F32逐行差0，fresh目标向量差0、query和目标的raw CLS＋L2 oracle差0，正确片段实际排第2。故至少该题不是缺正文、切片截断、池化输出、向量错绑或dense漏召回，不能用旧E5结论代当前根因。原PDF适配实际只输出pageOrdinal，未输出pageLabel，而既定精确定位核验同时要求二者；这会独立阻断PDF被判正确，不能删除／放宽原断言，也不能据单题宣称其余九题已召回。另原结果仍有大量近似但不适用片段，不因定位修复就宣称相关率通过。运行记录及输入见原tasks。

1. **先修来源定位，不修改已确认版本**：复用[pypdf7的page_labels](<https://pypdf.readthedocs.io/en/7.0.0/modules/PdfReader.html#pypdf.PdfReader.page_labels>)取实际显示标签，pageOrdinal继续是稳定页序；正常数字、自定义罗马／前缀标签均来自原PDF结构，不按验收文件名或页号臆造。缺失／坏标签解释、长度及结构限制须明确拒绝而非静默改文本。适配标识升级；标签解释新增是正式表示变化，原文和raw SHA不变也必须新候选／预览／Apply成新版本，绝不补写旧metadata／引用或偷换旧索引。以一份有默认标签及一份自定义标签的合成PDF验证原页内文本／scalar不变、标签准确、拒绝路径和旧版本保留，再走最小真实候选／Apply／引用链。影响T005／T011／T019，FR-004／010–011／028及SC-001／002／011–012。
2. **先分段再优化生命周期**：单题组件诊断中，numpy／ORT／tokenizers／USearch imports合计约1.553秒；模型SHA约0.269秒、ORT构造约0.819秒、tokenizer加载约0.576秒；实际encode推理约0.0075秒、索引load约0.025秒、允许集合get约0.0036秒、exact search约0.0013秒。此计时有嵌套且imports在原query之前单列，不能相加冒完整Host；该诊断Start至最后首Close约4.321秒也不是原HTTP P95。当前Go每Query还有多批pin/hash、当前权、来源／map、可能冷Node/control及正式交付尾，先在原Query/native路径增默认nil的可信进程内有界时序collector，固定phase／计数／字节／耗时／结果类别，不含正文／路径／凭据，不进公开DTO、wire或stderr，不移动任何校验或承担资源。以现有真实Handler＋Store＋SQLite＋授权＋实际native子进程的in-process网络用例，对照同请求client EOF／首Body.Close与server原Flush尾；明确它与独立Hostbinary／原30样本的差异。原严格单帧及Wait／双EOF／首Close不动，worker内部数据仅本次受限组件诊断，不伪称Go可拆出。原Go／HTTP单Query实测把资产pin＋完整SHA测为817.3189ms／3591文件，而Launch仅6.1797ms；它不证明整段可省。固定Go1.27.2的当前`io.Copy(hash, *os.File)`会经WriterTo→Windows genericWriteTo→另一次Copy，为每文件建立32KiB暂存；只换CopyBuffer会被该快路径忽略。先做两文件机械增量：原Start栈内只新建一块32KiB，串行传入原pin函数，以只暴露Read的wrapper屏蔽WriterTo（不增LimitReader／不截尾），逐文件仍新sha256、完整EOF／实际字节与digest比较、原CreateFile共享方式／retain-before-Stat／全部祖先pins／当前权／Wait及首Close全不变；原private兼容调用nil-buffer仍走原Copy。不是跨请求缓存或新owner。以小合成空／小／跨buffer／较大输入及short-read／error／快路径spy做固定小次数paired，比较真实字节／SHA／EOF／首错与每批分配量，buffer计在批内；再一次当前原native保护case核受影响尾，不重复真实Query凑性能。若只有分配改善，结论只限分配，不签wall time／Host三秒。此项不设为开发覆盖／相关选择的前置。其后仍保持one-shot，不先引常驻／缓存；若完整分段与实际差集表明仍需生命周期复用，再在本节最小细化，仍归原实体／单注册／安装总预算，精确scope／身份／epoch／runtime／manifest及失效／取消／unknown尾，不建池或服务。影响T011／T013／T015／T024，SC-002／009及原V001／V008–V010／V013／V015。
3. **候选覆盖与相关性选择分测**：已有成熟接缝是[USearch2.19.3模块级exact search](<https://raw.githubusercontent.com/unum-cloud/usearch/v2.19.3/python/usearch/index.py>)和[SQLite FTS5](<https://www.sqlite.org/fts5.html>)；前者继续只搜当前允许F32矩阵，Python Index.search的radius未下传，不能当拒答器。开发corpus在任何检索指标／阈值评估前固定，主区候选池须明显大于所测Top20，不能把全允许池恰为20时的@20全取称为覆盖改善；另区小集合只作scope对照，不冒规模证。只追加独立背景时保持既有unit正文及query／gold／family／partition不变，不看holdout指标调样本。对照以当前允许集合先物化局部FTS和局部统计，绑定参数／字面量转义；unicode61与trigram互补但同属一个sparse家族。先比较dense／sparse／混合候选的完整quote覆盖，再决定是否接入生产，不全库TopK后滤。混合只借[成熟RRF与身份去重契约](<https://raw.githubusercontent.com/langchain-ai/langchain/master/libs/langchain/langchain_classic/retrievers/ensemble.py>)，各分支先唯一化、sparse家族总权重不双票压dense，不安装LangChain。RRF／BM25／cos均不是相关概率，也不能用缩成固定Top1掩盖漏召回。对候选逐条作通用相关性选择与授权来源内重复／高度重叠span去重，保留独立的多条有效证据，最终0至请求limit／最多5，不补满；无稳定precision／recall折中即不采用该门。仅在独立开发calibration确定参数，按主题族隔离holdout，记录返回数量、近似不适用误收、无证据、跨语dense-only、多证据保留及去重损失，不调原验收集。原E5开发profile／旧阈值和旧CE不复用为Granite证据。影响T013／T015，FR-001／007–013／026–027、SC-002／004／010。
4. **依当前表示证据只试一个LF物理块增量**：独立calibration已证明dense@20完整覆盖8/8有答题／9/9 quote，而g02完整gold仍在256-token窗内排11，窗内前830个scalar是其他正文；g16两远距gold分别在原文[0,286)与[2827,3199)的LF块内，不能同unit去重成一条。此证据支持可证伪的混杂表示假设，不等于Granite内部机制结论或缺文／截断。正式PDF实际只有Text与页序／标签，没有dev的headingPath；XLSX原正文已含真实header—value，字幕也无额外speaker结构。因此本次不补标题／文件名／生成解释或把fixture元数据喂模型，只借[Docling HybridChunker的已有结构先分、超长再token切分原则](<https://docling-project.github.io/docling/concepts/chunking/>)，不安装其包或transformers。唯一Granite候选以原文U+000A LF划物理块，LF归前块；空白行附前块、开头空白附首块，CRLF及其余原字符不归一化。相邻非空块不为填满256而合并新增正文，不设新最小长度；下一窗起点仍取上一实际窗末32个有效源token的scalar起点（不足32保已有全部），跨块保持连续原文重叠但不跨unit。每窗最多256总token；超长块在本块末端内沿原真实tokenizer offset／2048-scalar lookahead切分，尾部完整排空。body必须恰为原Text[start:end]，覆盖终点严格前进且无洞，异常offset／极端空白无法在原限制内前进则明确失败，不交付部分覆盖，不扩大20k units／32MiB文本／50k chunks／512模型总tokens限制。短行增chunk和重复是实际代价，须记录与容量门；这不是PDF语义段落AST。旧空profile的E5窗规则保持，不重启其模型试验；Granite精确配置新增`chunk_layout=lf-source-blocks/1`并形成新package／configuration及新派生manifest，旧正式内容／版本／引用不动，旧47行派生不冒新布局兼容。以真实固定tokenizer核默认LF／CRLF／开头与连续空白／长块／短块／无LF／Unicode和完整scalar覆盖、32-token重叠、预算／明确失败，随后仅新派生和12题calibration与原冻结基线对照；holdout仍封存，不调fixture／标签，不重跑完整25／30。该布局只检验混杂长窗，不宣称解决g06否定、g17近似不适用或0至5选择；仍按第3点另证相关选择，多证据与同unit远距span不得压成固定一条。仅依赖实际改变重建chunk／向量／后端投影，新的引用仍核原正式scalar；其他同空间复用须完整绑定和实际准入，不接管旧活授权／owner／unknown。

5. **独立补来源交付屏障，不冒称全路由已安全**：普通`KnowledgeDerive=nil`的合法source更新／停用／删除Apply不必改变auth、OpenEpoch或published／Cordis tuple；已有Query native后source重读有效，但不能覆盖其后整包准备窗口。实际Knowledge HTTP的原`h.write`最终callback目前也只有route授权与`a.Check`，不是Query的publication／source检查。因此先用真实Resolve＋独立合法workspace.write／原claim的普通Apply，证伪prepared-delivery分界；test-only Marshaler先完整准备旧typed Evidence bytes，再同步完成另一写请求、返回旧bytes，调用生产使用的同一callback builder及原`h.write`，不增生产test hook。原callback只有授权的RED与修复后的零整包负例分别留存；这是prepared边界／原正式Apply证明，不冒完整Handler路由或native Query精确时隙的E2E。修复仅复用`KnowledgeSourceVersion`与原`KnowledgeRecords` port，在原OpenOwner一次`withKnowledgeFacts`读turn内用底层`f.ReadKnowledgeSource`批核有界不可变witness（来自真实Evidence的SourceID／Version／ContentDigest，不从客户端reference补digest）；去重只合并同tuple，冲突tuple拒绝。Query要求current active、同version／digest，任一变化整体失败；Resolve读指定历史version／digest，复用原current-deleted content barrier，不能要求历史version仍current或active，更新／停用旧引用正控仍可读。action内不再调用owner读取／publication／RuntimeCatalogEpoch或installation关联读取helper，避免turn／mutex重入；传原knowledgeOwner的当前auth＋CheckRuntimeEpoch，关联校验保原批外位置，不凭此签其额外并发语义。Direct Go Query／Resolve在现完整Marshal与原current检查后也用此核心；HTTP在原authorizeRoute／a.Check后再真正执行同request-local closure的一次批核，不缓存授权、不拥有新资源、表、port、registry或claim。为避免用Query已cancel的inner ctx或另起10秒，只有query route在实际Dispatch前建立一次外层原10秒绝对截止，贯穿Dispatch及原h.write准备／check，Query内部只继承更早截止、原write返回才cancel外层；这是10秒覆盖面扩到HTTP准备／检查的窄delta，不放宽或重置预算，Resolve不因此新增任意期限。最后读turn是source事实线性化点，不承诺之后每网络字节均无变化；HTTP末callback尚无publication／Cordis重核，不把source补丁说成这些tuple的原子联合屏障。未变／无关source更新、Resolve更新／停用历史为正控，Resolve deleted及至少双source Query只改第二source的update／disable／delete为整包负控，实际auth／epoch保持须正证；pub/Cordis不变控制只在原installation集成fixture有真实witness时另证，不添生产getter。空结果／coverage状态或全部关联并发、完整路由／native与全部V011／V012不由prepared组件代签。影响T017／T018及V011／V012，独立推进、不作LF质量前置。

6. **只冻结一个有已知反例的选择实验，不冒可靠准入**：新LF的12题calibration已经完成，不能重复prepare／ABI或再断句微调。其dense20覆盖8/8有答题／9/9quote，但g02完整证据仍排14；保持原dense顺序、cap5的任何单调cos门限都不能恢复该证据。局部密度／Local Scaling的只读核证也没有把实际条件错例归因于doc hubness，不增加LS、中心化、训练、旧reranker或新模型。本次冻结的仅是一个明确可被holdout否定的通用选择合同：只在当前allowed dense20候选原序上，使用原`cos = 1 - distance`，保留`cos >= 0.78`；同workspace／source／version／unit内，若与已保留span的交集满足`5 * intersection >= 4 * min(lengths)`则视为重复，否则按序收至`min(requestedLimit, 5)`，没有通过项就返回0，不补满、不按unit只留1，不用sparse一致、query ID／文件名／标题／gold或条件词特例。所有数值必须有限，位置须为同冻结原文的合法scalar；异常整体拒绝，不能当低分静默丢弃。该合同是有限实验而非生产采用：0.78位于calibration既定非支配区间(0.7766414285, 0.7816602588]，只检验截去弱尾时保原cap5已有7/8题、8/9quote、3/4跨语及g16两证，不把它冒成保dense20全覆盖。已知calibration返回17项、仅8项包含完整gold、g17仍有2个无答候选，未达相关性／拒答准入；gold外未标注项不因此被断言语义全错。固定区间去重在该组没有移除候选，不能虚报去重收益。接下来沿原LF prepared `026c523f843255c3475ea8e71f4bfdfed7d1d53f99a26a4e0851051b8a2cf403`、原probe及同一模型，仅一次`--partition holdout`的12题真实查询，不再prepare、改布局或扩大完整25／30轮。选择函数只接scope／不可变版本定位／key／scalar／原score，先完成选择，再由外部标注评估完整quote比例、实际返回数、近似不适用／无答、跨语与多证损失；不得把label传入选择。保原报告及原物理尾，输出一份本次必要结果工件归原tasks，不新建框架、进度表、报告链或自动学习系统。holdout看到后不再改本合同／门限重验；若仍无稳定precision／recall折中则不接生产Go／native、不更新正式默认资产、不称质量通过，如实列出所需的进一步重要选择。此项不声称已经解决适用性语义，也不等于对所有可能方法的不可行证明。影响原T013／T015和V008／V010／V015，不改变SC-002或原验收题。

**本次性能线的有界只读核证（未实施、无收益签字）**：微软[图优化online／offline约定](<https://onnxruntime.ai/docs/performance/model-optimizations/graph-optimizations.html#onlineoffline-mode>)和[SessionOptions公开API](<https://onnxruntime.ai/docs/api/python/api_summary.html#onnxruntime.SessionOptions.optimized_model_filepath>)及v1.23.2绑定源码确认，`optimized_model_filepath`是序列化输出而非自动缓存命中；每个one-shot若仍加载源图并设置输出路径，会继续优化并写盘。预生成同源、同ORT／EP／优化级别／CPU约束的优化图后，以禁用在线优化的fresh Session加载，才是可区分的加载策略对照；imports、图读入／其余初始化、tokenizer及Host成本仍存在。旧诊断0.8185323秒是Session总量，不是纯图优化耗时，也不能和其它cohort嵌套计时相加推算三秒。此批没有生成／启用派生图、A/B或新性能轮；不更换Embedding模型、不改当前运行时默认或缩减原尾。若未来在既有技术授权内选择此接缝，须先在原设计细化同源官方SHA／派生bytes／ORT build／CPU约束／精确config与manifest、FP32输出资格及必要最小fresh-process差集；在首次Query内生成就必须计入冷首次，不能以预热／挪计时掩盖。此处仅保存成熟API事实，不预先采用缓存、常驻、派生模型或新增任何框架／依赖。

**本轮ORT加载策略最小差集（已执行，不采用生产）**：固定P→A1→B1→B2→A2已在同一套参数下实际执行一次，[原结果](<../../.data/logs/007-knowledge/granite-ort-loading-probe-20261109/run-ort-native-loading-20261109-p-a1-b1-b2-a2/run-result.json>)退出0、SHA `7860cf4dbb0b7a6a98defdb0da01ff19b4e8c8ab5e804674677b44644f18a552`；五个fresh进程各只有一个真实Session／两次原run，CPU1／原Job双2GiB／三EOF／原Wait／55项首Close全部known，全部冻结输入前后相同。四条独立合成文本的token／mask、rawCLS和最终F32在P/A1、A1/B1、A1/B2、A1/A2的32项比较中逐元素及逐bit完全相同；这只是本组输入数值资格，不签任意语料／空间／后端兼容。P仅在实际尾成功后发布[派生manifest](<../../.data/logs/007-knowledge/granite-ort-loading-probe-20261109/run-ort-native-loading-20261109-p-a1-b1-b2-a2/derived/manifest.json>)（SHA `449c5749f79247c5fb633a4348bc14e68d2d894345de836534c6ec83c354e5fa`）；优化图428046475B／SHA `8259f3f0f2a2374592273719bb547767e231c543b4a3317945c3dde16c09b7ea`，仍是私有实验派生物，不入正式资产清单。实际ORT1.23.2 build `a83fc4d58c`，P有NchwcTransformer硬件相关序列化warning，不能外推跨硬件可移植性。Session wall P/A1/B1/B2/A2分别1.2954658／0.7331928／0.6512993／0.6860638／0.6846277秒；两组净差B1−A1为−0.0818935秒、B2−A2为+0.0014361秒，未显示一致改善。完整Start至最后首Close分别3.9844797／3.0210815／3.4207557／3.4890811／2.8633377秒；B原样包含约0.52秒额外派生hash，不能减掉该实际成本重写总时，也不能把Session净差冒充Host时延。P Session包含优化及序列化、另外生成后hash0.2708672秒，完整生成生命周期不偷扣；内部纯优化／纯tokenizer、CPU品牌ISA和OS缓存状态仍未观测。P峰Job1289142272B、四对照最大1045110784B只是原诊断Job口径，非Host总额。依据原定“无可判别净改善不接Host”，本策略不采用、不改生产worker／工厂／清单，不继续同类网格；原P95、相关选择质量及FAISS门仍未闭。

**上述单次试验的运行前冻结设计**：依据上一段已核公开API，007父代理选择一个同官方源图的受限性能实验，不追加Embedding候选或第三方依赖。只复用原私有Python／ORT1.23.2／CPU1 SEQUENTIAL／noSpin、固定Granite graph与tokenizer及原observer；不改生产worker、Go工厂、模型选择、正式资产清单／来源／索引或任何旧root。先在正常CREATE_NEW私有实验根，用原官方图、与现状相同的ALL优化选项创建一个Session，单独序列化一份优化ONNX；生成阶段／图字节与SHA／ORT build／CPU约束／原资源尾独立记录，不从首次查询成本中偷扣。仅该阶段原Wait／三EOF／所有首Close明确known并且源资产仍精确匹配后，才可把派生文件作为实验输入。随后按A-B-B-A串行四个fresh-process（每个只有一个Session）：A是原官方图＋原ALL、未设置序列化输出；B加载本次派生ONNX＋显式DISABLE_ALL、同样不输出模型。原worker的tokenizer／batch／raw logits[:,0,:]＋L2直接复用；若只在私有诊断构造器处替换真实ORT加载参数，必须记录实际文件与优化选项、不得模拟Session或改生产hook。固定少量与原验收／holdout无关的合成query／passage，先比实际token IDs／mask／shape／dtype，再核选定原始FP32 CLS及最终向量逐元素／位级差、有限值与norm；不自设更宽容差或由cos接近1签空间兼容。所有样本及图生成均在同一原Job2GiB／CPU1／真实stdin EOF／双输出EOF／原Wait／11项首Close约束下，首失败保原码和根，不自动再生成或重派；不并驻两Session。当前只一套配置对照，无其它优化级别网格、预热、常驻或缓存。完整Start至最后Close、imports／hash／Session／tokenizer／首run及CPU／memory分别列出，嵌套不可相加，fresh-process不冒文件缓存冷；只能判断这套加载策略净差，不能全归图优化。若没有可判别净改善或数值资格失败，就不接Host；若有改善，仍须再据实际数值资格细化精确派生bytes／源图／配置／manifest／原资源owner绑定和最小真实公开HTTP差集，不能先换加载文件或签原P95。旧完整25／30失败、LF与唯一holdout均不重跑；当前研究不签任意输入／后端兼容或Host安装总内存。影响原T011／T013／T024、SC-002／009与V001／V010／V013，既有单实体／单registry／当前权／unknown及正式事实owner完全保留。

**原实体内Query Session复用增量（实现子范围通过，完整门未闭）**：原生ORT加载策略已实证无净收益，不继续图优化网格，也不由单个Session耗时推算Host三秒。此前每个Query重复同614MB闭包的pin／hash及Python／ORT初始化；原§6预算已允许驻留model，但原NativeCall是单帧后关stdin、EOF／Wait才完成。本次仅细化当前Granite Query的原实体内生命周期，保持原模型、FP32 rawCLS＋L2、CPU1／单worker2GiB、原10秒完整Query预算和原始冷首次；解析、build及默认E5保持旧one-shot，既有失败、LF和唯一holdout不重跑，不新增完整25／30轮。

本次sole契约原位接纳`aboard.knowledge.query-session/1`并由原generator生成；795B配置SHA `6c19ce414970fe812ccf2d1e60eca7b44eafd757f1299756fcb1fc4d6d2d5e20`、实际package `6506e64dd8bcdb3ba6a0a7720e4abd54bb759eb6ac09367f86acbb3947f84211`与新明确派生manifest绑定，不冒旧`109d…／4f3…`兼容。原Algorithms源码／AST未变的静态资格、17项mock wire测试、3组Go协议单测、受控Session测试（含真实子进程及资源空交接）／3组配置测试均只签各自范围。随后[真实单SRT及原发布替换](<../../.data/logs/007-knowledge/query-session-actual-publication-cas-9f540b3e34a04f499f52fa2d97efc74f/actual.log>)24.32秒通过：同原call／PID63856连续两次Query、完整公开Evidence相同，首ctx返回后取消不伤第二次；真实v2 Apply及带旧manifest CAS的新generation派生后，旧producer以EOF／Wait／4022项pins尾known退休，新原producer105232服务新manifest。末次scope关闭原Stop杀进程exit1、Wait及双输出EOF／pins均known，是已知物理结束而非自然exit0；不能把业务帧完成当物理尾。原独立Host的[单来源公开闭环](<../../.data/logs/007-knowledge/query-session-public-651c5f774f9a4089a5f80fbb8d814dbb/public.log>)46.36秒通过，28项选定输入前后相同：首ready查询2.9151703秒、同代后请求114.4794毫秒、Host关闭重开后首ready查询3.054465秒，均包围原客户端EOF／首Body.Close及DTO／Evidence检查，没有排除冷首。它们不是纯HTTP分段、OS文件缓存冷态、完整30题P95或总RAM证据；重开首样本仍超过三秒，不签SC-002。保留该有实测后请求收益的实现继续原完整门，未把候选／相关选择宣布正式采用。本轮继续补验[原workspace32／installation64容量闭环](<../../.data/logs/007-knowledge/query-session-original-capacity-f3dc77fa164c4710b906fd06e463894f/capacity.log>)9.51秒退出0、16项输入前后相同：真实fresh6／7、当前DB授权与两workspace队列共用Store原唯一capacity，resourcefree实体／control配真实受控producer，核idle1→活动请求2→idle1、local ordinary31／hard32和global ordinary63／hard64；饱和零新帧／PID、别区局部正控、固定key控制claim可达且不能promote，保持填额时原退休只退自身1、各自refs释放后才0并恢复普通准入。它不代真实模型注册、所有控制业务、安装RAM或独立Host总资源门。另[唯一原Session数值对照](<../../.data/logs/007-knowledge/query-session-numeric-20261109/run-query-session-numeric-20261109-a1-a2-b/run-result.json>)退出0、SHA `6f550ad92491813ef8bca3747849ac4e8e3fc2b3e21337fd2b127eb400cf4af8`：两条独立合成literal，三个fresh进程各一个真实Session，A1英文一次／A2中文一次／B同Session英→中→英共5次原embed；token／mask／rawCLS／原once-L2 F32的12项数组比较逐元素及逐bit一致、零差，46输入前后相同，原CPU1／Job双2GiB／三EOF／Wait及33首Close全known，74个实际native模块闭包相同且私有MSVC guard通过。只签这两输入的当前Algorithms数值资格，不代完整serve管道、任意语料、质量、P95或总预算。

本轮沿原T022／T028补[真实管道部分出站写入负例](<../../.data/logs/007-knowledge/query-session-partial-outbound-e6049fa146a24f88951c1673a6278c05/partial-write.log>)，2.74秒退出0、10项参与输入前后相同。受控真实producer在第二帧只读850790字节正文中的64字节；同时核原writer锁仍持有、同令牌已dispatched但writeDone未完成、producer仍活且原占额为2，才分别触发本次ctx取消或让原child退出。两者均零结果、终止原session，原Wait／双EOF／Job及pins首Close核证后占额0；旧部分写operation不重派，新的明确请求仅在该尾known后才获得不同producer。取消exit1、断输入exit17都是已知物理结束，不冒自然成功或unknown清除。此delta仅在原测试child增加闭集模式及新的组件测试，没有改生产process／Session／协议／模型，也不代真实模型、任意写故障或安装资源整门。安装总额、其它部分出站写／未知结果及真实Wait或Job首Close故障仍未验；受控资源空交接不能代原业务parse／build全部顺序证据。下面保留实施前冻结设计及全部未闭义务。

- **唯一owner与精确键**：仍只在原`agentRuntimeEntity.knowledgeCalls`保留一个session-mode NativeCall，不增加实体字段、registry、资源池、旁路cache或第二容量owner。复用须同时满足同installation／tenant／workspace／可信principal／OpenEpoch、完整runtime selection（provider／version／contract／package／configuration／model／generation）以及同published manifest与原held-root身份。不同键或进入parse／build只在旧session已idle、先原子标retiring封住派发、原尾known后再获取同一物理slot；busy沿原有界冲突／等待，unknown继续fence，不能先起替代PID再排旧尾。未授权调用者不能以不匹配键触发退休。
- **原总账，不借旧权**：首请求释放前，原NativeCall多持其原allocation的一个distinct owned ref至进程／原Job／全部pins首Close与EOF／Wait均known；该ref只有记账作用，不是权限或首HTTP ctx。首请求和该物理owner共享一次原count，之后每个HTTP仍以自己的当前授权、原RequestClaim／OperationReservation准入、串行等待及交付；不为同一个process再建第二物理allocation，也不把新请求绑到首请求的claim借权。当前原界限是workspace32／installation64（普通保留各一控制余量），不改为测试发明的容量1，也不借控制余量；驻留计一普通占用，新请求在其原普通余量内计账，饱和则零派发。idle驻留只保原模型Session与原已核不可改写pins，不执行后台计算，不缓存正文、权限或索引；每次Query仍重新核hash／load该index与本次allowed矩阵。
- **显式wire与兼容**：在唯一OpenAPI的既有KnowledgeNativeRequest／Response契约枚举接纳`aboard.knowledge.query-session/1`，不复制DTO／schema；原`aboard.knowledge.native/1`完整九绑定及单次EOF语义不放松。新mode只允许query，同一producer固定八个非operation绑定字段，只让每个已准入请求携带自己的OperationId，sequence严格递增且完整九字段／seq响应精确匹配。新mode进入原Granite配置`query_lifetime=entity-session/1`和实际package digest，新manifest须显式派生／发布；旧`109d…／4f3…`不冒新配置兼容，正式来源／版本／引用不改。源状态与关系、publication／Cordis、epoch及本次fresh currentAuth在串行等待后、临派发和原末交付屏障照常核验，绝不复用首Authorization。
- **业务帧不等于物理尾**：只有确实派发、唯一pending请求可消费一个有界合法响应。原call的唯一reader持续覆盖idle；无pending响应、重复／旧ID／超前seq／非法帧都不可排队留给下一请求，而是不可复用并退休排空。每帧完成只证明该业务结果／producer仍由原图拥有，不声称物理结束。取消权以同一dispatch令牌／互斥边界线性化：完成A先失效其取消权再准B，旧A迟取消不得杀B；尚未派发取消零IO，部分写或是否发出未知则退休且不重派。10秒覆盖原容量与串行等待、冷启、推理、完整JSON及原末屏障；原quota限制等待者，不能新无界队列。首HTTP取消与常驻寿命分开，但活动请求取消须停止其唯一原producer并收真实尾。
- **原终态与失败保持**：原process已有`waitOriginal`只Wait一次并区别非零退出与物理未知，直接复用其waitDone，不改共享process实现。idle死亡同样触发原call收尾，EOF／帧不代Wait；仅原Stop／退休／原scope关闭或实际死亡之后，以原stdin EOF、双输出EOF、原Wait、Job和每项firstClose认定物理终态。首Close或Wait未知仍保allocation和原graph，不第二Close、自动重启、重发／重嵌或释放unknown；已知死亡的本次业务失败不能洗成ready。后续独立请求只能在旧尾已known后按正常准入新建。
- **落实与最小可证伪验证**：父负责原NativeCall／实体共slot与Query桥、sole协议及配置集成；worker只复用原Algorithms.model／embed与原固定帧代码，不新推理框架。先用真实受控合成子进程核同PID连续帧、原count在idle保1／后请求暂占普通余量且最终归0、未发超时零IO、原ordinary饱和拒绝；卡住取消破坏动作验证旧A不能杀B；idle与busy的late-frame／死亡、首次Close未知、不同身份／root／epoch／publication、idle到build／parse及尾未known无新PID；再用真实Granite和原sourceGate／公开独立Host核至少两次Query复用／关闭后原尾、冷首次与完整HTTP分段。控制子进程不代ORT或业务质量，少量HTTP不签完整P95；未见净改进不采用，不排除cold首或偷扣最终排空。映射原T011–T013／T022／T024／T026／T028及V001／V009／V010／V013／V015／V016，保持原ID、Owner和整门未验。INV-01／04／11／13的正式事实不变；INV-02／03／18及VI由逐帧scope／fresh current与原末屏障保证；INV-05–10／14由原epoch／单注册／显式新contract／原unknown围栏保证；INV-12／15–17／19由原唯一slot、总账和真实物理尾保证；INV-20／21仍只有本地固定无秘密协议与合成负例，不冒OS沙箱；VII仍要求原独立Host完整门。此设计须原tasks同步、只读analyze后再实施，不申请豁免。

**顺序／责任与差集**：007父代理协调原plan／tasks、PDF适配、开发选择及集成；独立开发fixture与Go诊断写集可局部委派，业务端点／正式owner／共享locator不动。内部Native契约增量仅在sole OpenAPI原位接纳再生成，保留他人dirty输入，只协调实际同写冲突。先完成PDF定位及Go观测两个可独立证伪的小闭环，再按开发覆盖／选择证据实现最小检索增量，必要时才细化生命周期复用；按稳定T005／T011–T015／T019／T024和对应V回填，不重编号／勾整门。新增／改变部分须重验，原未受影响的当前权、unknown、strict frame、生成DTO预算证据按输入差集复用；改变lifetime后才扩连续请求、版本／root／身份／epoch错配、撤权、取消、晚帧、排空和总预算负例，不拿已有one-shot尾代签。只读analyze在受影响原工件同步后进行，再实施；这些设计与开发对照不签原质量或P95。新的完整25／30轮须在必要独立工作完成后另行集中提出；主门未过不借FAISS换名过门。

**宪章增量复核**：§8逐项设计证据仍有效。INV-01／04／11／13由原输入／pypdf标签→新候选／Apply及正式digest保证，INV-02／03／18由每次原scope／当前权和allowed-first保证；INV-05–10／14不改重开、原schema、单注册、提交或unknown规则且禁止旧key重派；INV-12／15–17／19由观测不拥有资源、旧one-shot逐请求及新Session退休／终止时的原Job／EOF／Wait／首Close与原安装总账保证，业务帧不当物理结束；INV-20／21仅固定数值观测、私有合成工件、无worker凭据且不声称OS恶意代码沙箱。原则VI由两区／身份负例与允许集合控制守护，原则VII原公开消费者／独立Host门保留，in-process测量不代完整验收。尚未运行的新变更一律unverified，不申请豁免。

### 3.3.3 成熟重排直接复用与原完整闭环收敛（2026-11-09）

本节依[新实施策略及唯一reranker确认](<../../.specify/memory/authorization.md#007-mature-retrieval-integration-20261109>)取代§3.3.2中的旧“新完整轮另请许可／不再接模型”运行限制；旧失败、唯一holdout不采用及全部有效安全／生命周期证据保留。业务规格、编号、各格式命中、返回相关率、引用、安全、完整冷首P95≤3秒、CPU1／2GiB、unknown／总资源和第二真实后端门不变。

- **一条实际调用路线**：只采用[FastEmbed0.9.1](<https://github.com/qdrant/fastembed/tree/v0.9.1>)的`CustomTextCrossEncoder`／`TextCrossEncoder`成熟query-passage分词与ONNX评分实现，不并装Haystack／LlamaIndex／FlashRank，不读后重写其推理／scorer。Haystack的RRF只是名次融合、不是适用性或拒答器；旧MiniLM重排换壳、Jina非商用许可及FlashRank默认下载／线程接口不足均不选。保Granite原rawCLS＋L2、原允许矩阵上的USearch真实检索、原Query Session及全部正式owner。替换此前未采用的自组装RRF／cos选择路线，而非再证明底层ORT被调用。
- **已批准的唯一新模型及依赖**：固定Xenova BGE-base导出revision `280bcc27a84e0b898c251e06fddb25171bd9b101`的`onnx/model_int8.onnx`（278825308B／SHA256 `2059d8ef0b6e935b4845e11b38c9af9e9e2e7b91f69fc99efe03254e0a7da8d3`），配套config／tokenizer／模型卡同revision；不混另一`model_quantized.onnx`，不现场量化或改Embedding。许可依据明确上游BAAI MIT及可信第三方的上游声明，保完整版权／许可与出处，导出仓无独立LICENSE的局限照录。FastEmbed官方wheel SHA `95042ac7f685bda6697861066d49f8b119fbde8b75ed5162bbb7e84e2dad0e1d`及必要闭包写入原依赖／资产owner，原numpy1.26.4／ORT1.23.2／tokenizers0.22.1不升级；只项目私有准备，不引Torch／Transformers／remote code。279MB不是RAM上界，原2GiB与三秒仍需实际准入与完整业务验证。
- **只做必要Host薄适配**：固定私有路径、`local_files_only=True`、offline／禁telemetry环境、CPU provider／threads=1／batch=1且不启动FastEmbed并行workers。若需继承组件，仅补原SEQUENTIAL／noSpin等SessionOptions政策，不改成熟分词、数组、原始输出或评分算法；读取实际选项及module闭包验证。保一原NativeCall／Job／allocation／pins／取消／Wait／EOF／首Close，模型对象只归此Session，不另建服务、池或registry。组件静态模型别名不是Host资源owner。新包／配置及BGE摘要精确绑定，旧6506／6c19 manifest不冒新运行时兼容。
- **正文仍由Host提供，组件不建内容主库**：原Go Query先构造当前允许集合并运行USearch，随后仅把命中的正式unit精确scalar片段作为有界临时ranking candidates交成熟scorer，不把全区正文／旧ACL存入框架docstore，也不把正文复制到index主库。在sole内部契约显式新增rank阶段／有界key-text输入和raw-score输出，持续Session通过显式新版本支持query／rank，旧native／query-session契约不静默放松；仍同八固定字段、逐帧op／严格seq、完整九绑定。Host核key属于本次候选、数量／有限分数／文本与原scalar完全一致，再必要排序／去重／0至limit且最多5，不填满、不硬裁1、不把raw logit当校准概率。每个阶段及末交付继续fresh权限、来源版本／关系、publication／Cordis检查，原一次10秒包含两帧、冷启和交付，不能重置。
- **完整输入反证后的成熟分块修正**：原LF物理行粒度在首个完整源集合上产生至少72099块，已越过既有50000上界；这是派生技术假设失效，不是业务规模或容量不足，不能提高chunk上界、截掉后半部或更改冻结来源／问题来通过。以现有`tokenizers==0.22.1`的真实`Tokenizer.enable_truncation(max_length=256, stride=32, strategy="only_first", direction="right")`及`Encoding.overflowing`成熟实现替换手写LF窗口枚举；独立clone splitter，原Embedding tokenizer／rawCLS＋L2与BGE评分状态不改，仍不新增依赖。使用同步`encode_batch([raw_unit], is_pretokenized=False, add_special_tokens=True)`的已核Unicode-scalar offset路线，消费主Encoding及全部有序平坦overflow。build局部薄适配直接把这些Encoding的`ids`／`attention_mask`／必要`type_ids`按原batch≤8及原padding参数送同一Granite推理／rawCLS＋L2通路，禁止把raw slice重新encode后假定仍是原256／32窗口；Query原文本embed通路不变，不复制tokenizer算法或另做逐字符／二分切窗。raw span只作原文引用，保首尾与中间无token空白的完整覆盖；库返回的实际输入tokens与所映射span必须随同一派生明确绑定。每个原正式unit单独处理，不跨PDF页／XLSX原unit／字幕cue边界；按原生overflow顺序消费完整窗口，不漏平坦overflow或只取第一支。256是包含实际special tokens的总数、32是源token stride，须用当前固定版本的真实接口与处理器核证，不以参数名推测。只将真实offset映回原Unicode scalar `[start,end)`，不decode token生成正文、不使用标题或gold切块；首尾／中间空白、CRLF、Unicode及归一化的边界须通过明确span分配和完整coverage／单调end核验证据，任何不能安全映射或原2048-scalar／8192B／256-token预算不能同时满足的输入明确失败，不暗截或放宽。50000 chunks、20000 units、32MiB源文本与原Job限制均保。新`chunk_layout=tokenizers-overflow/1`与新package／configuration精确区分旧LF，必须明确新派生；正式内容／历史引用不修改，旧索引不冒兼容、unknown不fallback。影响原T011–T015／T021–T024及V001／V007–V010／V013，原source权限、score0、候选50、limit≤5、两阶段协议和全部质量／时延门不变。验证先固定原生Tokenizer overflow／special／scalar／空白／预算正负例，并对原失败冻结3470units做只读派生布局计数与逐unit完整coverage（不取gold、不运行模型），再原真实代表性摄入／Apply／Query／Resolve／重开及完整25／30。当前3357551476库所关联Host61880原Wait未证，保留且不清理／重开／接管；若该唯一已知可复用库仍无原正证闭尾，安全隔离后仅在新正常准入合成root重新通过原生＋Apply建立原冻结25来源，有明确不可复用原因，不复制真实DB、旧权限或伪称已复用，也不重派旧operation。
- **成熟重排批处理接缝（当前技术修正，2026-11-09）**：原冻结25份的新版完整试验已越过LF规模错误，但首Query在10.0093662秒返回409／RECOVERY_REQUIRED，未取得30题质量或P95结果，原Host99932的原Wait未证保留。一次独立合成[原worker／原Job分段观测](<../../.data/logs/007-knowledge/mature-phase-probe-20261109/mature-long50-audit-guard-20261109-one/mature-phase-synthetic-long50.stdout.log>)实际同50份Granite256-token／BGE完整276-token输入，原CPU1与双模型同进程、逐条`batch_size=1`的BGE冷段9.7427184秒／同Session热段7.5945567秒；实验Job峰1890365440B、原Wait／三EOF／11首Closeknown。构造输入与build已经热Granite，不能称完整冷首Query或把差值当纯模型加载／Host开销；它仍足以证明当前逐条调用成本假设不适于代表性50长片段，不能先归咎Source／授权或放宽期限。仅把现成FastEmbed `rerank(..., batch_size=4)`作为**一个预先固定的小批处理方案**直接复用，50条由成熟组件内部最多13次前向处理，非四线程／四worker、不复制tokenize／推理／排序算法；不做参数网格、无内存或吞吐失败后自动换2／8／更大值。完整pair512事前核验、所有key/raw有限score原序、Host strict>0及0..limit≤5、原CPU1／2GiB总进程预算、10秒一次期限与完整原冷首P95≤3秒均不变。设计时batch4的峰值、数值及实际收益未证，已有batch1约1.89GB不能代新形状资格；随后[唯一固定批4观测](<../../.data/logs/007-knowledge/mature-phase-probe-20261109/mature-long50-batch4-20261109-one/mature-phase-synthetic-long50.stdout.log>)已完成，同一完整50长pair输入分别观察到13次原始ORT前向（12×4＋2），无score／数组／SessionOptions替换。BGE冷段12.2921992秒、同Session热段10.2294725秒；原Job峰2108637184B、ProcessCharge峰2107449344B，均仍在原2147483648B硬限内，但余量仅约39MB，不代安装aggregate。PID103572原Wait／真实stdin EOF／双输出EOF／11首Closeknown、43参与输入前后同；完整报告SHA `67f119d87f0ba4c03ec75894200c0cbd6540e9796e37c5160365c5451f245696`。异时段及被动Python帧观测不支持精确单因素加速比，也不是Host P95；不过本固定批4未取得可用成本改善，**不作为首Query超时的修复采用，不继续2／8网格或据此重跑原full**。其配置1771B／SHA `01825afb07e6ded1c843c7338d74f3168f4b2d95a51614104e98660ba498d84c`仅为未采用候选，逆置唯一batch项恰恢复原711d8600批1配置，模型／分块／正式事实不变。原BGE-base主线仍没有原三秒准入证据；若需改用一个更轻的本地多语reranker，须按唯一授权记录集中提交精确候选、许可与成本影响请用户决定，未批准前不准备另一模型或改变资源／质量门。BGE／Granite图、tokenizer／池化／原生分块／模型集合不变，但`reranker_batch=4`与真实worker必须形成新configuration／package，新明确派生绑定并拒旧711d8600批1结果；正式source／版本／引用不重写。先按同一独立冻结synthetic输入、原observer与同物理标准验证该唯一批4；记录真实批次数／顺序、各完整pair及原尾／峰值，不强行要求与批1INT8逐bit等同、不用分数变化调阈值；满足原资源与功能资格后回原相关证据／公开重开及必要完整主门，未过不采用或转FAISS。
- **质量与预算接缝**：固定候选上限50以覆盖已知dense20漏证风险，不以输出limit裁候选；此参数在新模型运行前冻结，不回调已看holdout。公开limit仍≤5。模型pair预算按BGE真实tokenizer的完整query＋passage核512，不能以Granite token数或无效的`max_length`参数声称守限，不能静默截掉待引用正文；超限走可追踪的有界span适配或明确失败，不交部分假证据。先冻结一组此前未评估、覆盖跨语／相近不适用／多证／无证据的新合成开发例，记录候选覆盖、全部返回相关、拒答与多证保留，再冻结必要选择政策；score／局部gold不代正式precision。失败有实际修复或可区分新观测才复验，不开阈值网格或重看旧holdout。
- **从现有正式事实到原验收**：优先通过原公共owner重开已known关闭的合成正式库，以新管道身份／新当前授权读取既有25来源和版本，不复用旧bearer／活owner／unknown。仅缺pageLabel的10PDF以原objectId与attachments明确UpdatePreview／原Apply重解释成新版本；XLSX／字幕及历史引用不重导、不补写。运行时版本只能经原注册／资源owner接纳，不能直接改SQL或伪tuple。新派生按真实表示／包配置变化与expectedManifest CAS发布；纯排序不无依据重解析或重嵌，兼容复用须有明确输入及字节资格，不能以正式内容保留冒索引兼容。先完成代表性原生→Apply→派生→真实重排→Query／Resolve→Host关闭重开闭环，再原冻结25／30完整主门；原fresh分支未授权403保护仍保，reuse分支已有合法execute不能伪造无权条件。主门过后连续FAISS及其余T／V，不让第二实现掩盖主门失败。
- **原生overflow技术身份与准入差集**：仅将布局／输入两条配置改为`chunk_layout=tokenizers-overflow/1`与`chunk_input=tokenizers-encoding/1`；当前1771B／SHA `711d8600d96f88cecaca11ad94afa3e9214793c4d3f680191225769b4195c29d`，逆还原恰原LF1734B／`7cadef9742fcf72aed158274f7f438a417afddfd7c752c3b43bd16438cc007b9`。Embedding及复合ModelSet `b051d4aafc1a319d8d586eb637a6623bd1cb8d2930bdb43e2338527c0daabf3d`不变；新worker／配置必须由新package及明确派生绑定，旧LF结果不能冒兼容。[原完整冻结输入的真实Tokenizer检查](<../../.data/logs/007-knowledge/overflow-frozen-input-b76a9bb9d37b4bd4820689c1167196ac/count.log>)把同3470units／原字节完整映成7511窗，全部scalar覆盖，最大256总tokens／947scalar／947UTF8B，未提高50000上界。这仅是原生分块准入与映射资格，不证明NumPy／ORT直接IDs数值、实际index、质量、时延或2GiB；原生派生／双帧与原版本CAS、独立消费者保存重开已完成新版子范围，实绩归原tasks；原30质量／完整冷首P95／实际资源门继续验证，不能以component或少样本通过提前采用。原Host61880的原Wait未证仍保留，不能重新登录接管；旧正式库不能安全复用时，以明确隔离的新正常合成root重走原生／Apply建立冻结25，不复制旧DB／权限／操作或清未知现场。
- **责任与差集**：父负责sole协议／Go两阶段桥、原plan/tasks与集成；可独立分写私有资产准备、worker成熟适配、正式库复用驱动，写集不交叉且Go／模型窗口按实际冲突串行。影响原T001／T005／T011–T015／T021–T024／T026／T028／T030及V001／V005／V008–V016，稳定编号与未闭checkbox保。先原tasks最小同步和只读analyze，再实施。INV-01／04／11／13由DB及显式Apply唯一owner保；INV-02／03／18与VI由允许集合、正式span、fresh当前权及末屏障保；INV-05–10／14由原schema／注册／epoch／CAS／unknown保；INV-12／15–17／19由原Session及安装总账／真实物理尾保；INV-20／21仅离线固定协议与合成资料，不冒OS沙箱；VII仍须独立消费者和完整主／次后端实证，无原则豁免。实施实绩：原私有33-wheel闭包已准备，sole新协议／旧20新50边界及12项worker mock均实际0；pure glue仅签候选与raw-score校验，不代模型。此前已验LF1734B配置SHA `7cadef9742fcf72aed158274f7f438a417afddfd7c752c3b43bd16438cc007b9`、ModelSet `b051d4aafc1a319d8d586eb637a6623bd1cb8d2930bdb43e2338527c0daabf3d`、package `ac60b0e3afe84dca05617f5b613c849feb58d675665a674a9b2e767c80ceca4d`已通过[正式来源事实提问／v2 Apply／双阶段／原尾](<../../.data/logs/007-knowledge/mature-source-grounded-lifecycle-8bce23239b1541eca0447ca083c31b5e/actual.log>)42.30秒及[独立Host保存重开](<../../.data/logs/007-knowledge/mature-independent-consumer-verified-paths-ba8cc3a4da044cdabd77eb72cb666084/public.log>)57.37秒。公开冷首5.6162793秒、重开首6.0156078秒不签三秒或30题P95；noGraph导入观察的额外被拒socket构造使该观察整体1，原红保，不冒OS隔离或外发成功。随后[原完整试验](<../../.data/logs/007-knowledge/mature-full-canonical-cue-3a66624f49144fb9b77b058cd77b5dd2/full.log>)复用25来源、明确Apply10PDF，首区NEW派生返回failed，30题尚未开始。对同一冻结输入的[只读原LF函数统计](<../../.data/logs/007-knowledge/mature-full-canonical-cue-3a66624f49144fb9b77b058cd77b5dd2/lf-cardinality.json>)显示3470正式units至少72099块，已超过未变50000-chunk上界，构成足以阻断本批主线的LF设计缺陷，不靠提高容量求绿。原operation及Host未证尾均保；安装总账实证、完整质量／P95和第二真实后端门未闭，不能用代表性正闭环勾完。

### 3.3.4 用户已准唯一Horizon替换候选（2026-11-09）

（本节已被 §3.3.8 同 Horizon 唯一 FP16 派生候选取代；历史候选全文及失败证据／授权原文见 [archive.md#horizon-replacement-candidate-history](<archive.md#horizon-replacement-candidate-history>)。）
### 3.3.5 向008 T017分批交付的技术接缝（2026-11-09）

按[直接交接授权](<../../.specify/memory/authorization.md#007-008-technical-handoff-20261109>)在原任务内补准确接口，不重开业务规格。当前Go真实provider仅USearch 2.19.3；JS声明FAISS不构成第二实现资格，FAISS仍在T030原主门之后。每批交付必须给出实际selection的provider／version／contract／package／configuration／model-set／generation、唯一lock与可复现本地受控输入、实际资格入口和原资源尾；组件ABI、准备、索引覆盖、业务相关率及发行相互独立，不能以其中一项替代另一项。

- **零业务技术准备／发布**：窄请求只带原scope／epoch／operation及已保存composition revision；NEW分支由原受信组合与冻结provider输入manifest映射精确runtime／artifact，不能从请求接收runtime路径、query、来源正文或派生意图。复用原OpenOwner／SQL生命周期事实、原entity／capacity、Cordis stage→ACK→原SQL确认；原Agent专用prepare不能冒Knowledge口，也不新增registry、权限中心或资源池。真实native资格只加载冻结的模型／Tokenizer／检索SDK并核实际ABI、CPU／固定配置；不得调用Query、Derive、Embedding、任何Session.run、添加／搜索／保存索引或创建正式来源／index publication。原Job、stdin／双输出EOF、唯一Wait和首Close全known才可确认本次native资格，之后原publication才可使该精确代可消费；失败、未知、重放、撤权、原截止和冷重开均按原生命周期分轴保留，不以配置存在或历史confirmed恢复当前ready，不以重新prepare／业务重建洗unknown。原调用者等待截止不等于资源结束；只读GET不启动准备。共享生命周期的必要泛化仅改原owner，不能复制第二套状态平台。

- **独立只读内容／索引状态**：新增workspace.read端口，由当前identity／workspace及当次关联权限收集原正式源，读取原DB已确认且物理结束的published事实，并以其精确manifest及文件指纹核派生工件；文件仅是见证，不是ready权威。针对当前允许的active源报告covered／missing／stale／unavailable／unknown的互斥计数和明确as-of；没有来源为空，没有发布为missing，原pending／unknown屏障为unknown，版本／digest不符为stale，已确认工件缺失或损坏为unavailable，不能默认为零或自动修复。该端口不经Query，不调用restoreKnowledge、Cordis stage／publish、Derive、模型、Embedding、SDK搜索或建索引，不建立新entity／native worker；只用原读取准入与原事实owner。最终再次核当前权、源版本及发布指针，变更则整包抑制；不返回无当前权源的正文、位置或身份。index-ready不等于能力prepare-ready、业务质量通过或008 T017完成。

  当前可消费子范围：唯一公开 `GET /v1/workspaces/{workspaceId}/knowledge/index-status`／`getKnowledgeIndexStatus` 已沿真实fresh 8/7、原native SID／ACK及scoped bearer、TCP Handler验证重复empty读取、串区和撤销会话整包拒绝，且原正式snapshot与关闭后固定业务表不变、原shutdown／首Close成功；它不调用Query、Derive、restore或native准备。其后在原独立7/6公开消费者中，又以真实native派生及原SQL发布建立ready索引：重复状态GET与原Host正常退出、fresh进程重开后的GET均读取相同source-set、publication头及精确runtime，所有新增GET均在原冷首次Query时钟和Resolve之后，不预热或替代查询、也不再派derive。该子范围有原Host实际Stop/Wait；它仍不包含安装aggregate峰值、瞬时私有计数、8/7非空发布HTTP或全部状态矩阵；fresh未投影分配与原Retention observer前置不匹配，未以写投影或放宽observer取得零预算结论。精确provider的原catalog映射和完整InputManifest已验证可消费。原native声明诊断随后捕获FastEmbed按系统GBK解码官方UTF-8 tokenizer配置的确定错误；仅对带成熟reranker的受控Python进程固定 `-X utf8`，不改全局locale、模型、库源码、算法配置或worker字节。修正后原真实8/7 PrepareAssemblyKnowledge已完成accepted-first、两个实际模型Session初始化且0推理／0索引变更、原进程自然退出／Wait／双EOF／全部pins首次关闭、typed目录首Close，以及原Cordis ACK内SQL confirmed；该次旧tuple实测中，相同operation replay与同Store新epoch冷读取未派native，内容索引状态仍empty。当前8/7普通成功Open按已保存意图、当前execute和已知资格可创建NEW零业务技术准备，因此必须把Open的新准备与后续历史／status只读零增量分开验证，不能把绝对零实体当只读证据。该资格不等于独立Host重启、真实业务相关性／性能或第二后端；不能以该局部资格、工件或status接口通过签008 T017／007整体。实绩与日志见原[tasks当前交接子范围](<tasks.md#008-handoff-current>)。

  按2026-11-10用户的跨会话USearch消费要求，旧tuple输入先完整核SHA，发现三项源码／锁漂移后不再宣称其当前闭集可执行；改交独立冻结的当前CPU4 provider完整输入副本及精确InputManifest。原工厂从冻结根重建同一artifact／logical package／config／model，原零业务prepare经原native真尾及Cordis／SQL确认；普通Open的NEW资格和其后的只读不增加派发也分别验证。工件、执行入口、精确身份和日志统一在[原tasks交接进度](<tasks.md#008-handoff-current>)及该处链接的实物，不复制业务DB、权限或资格行到消费scope。FP16源码／依赖／转换为本次交接保持暂停；该新工件可供继续主USearch，但不签原30题质量、完整P95、FAISS或007／008整门。

- **分批验收与写集**：先交已具资格的主provider／只读状态，独立推进无业务prepare，不能等007整体发行，也不能越过主门先做FAISS。sole OpenAPI及原生成绑定是唯一协议owner；007专属coverage／provider资格实现可并写，原Cordis／共享生命周期／entity仅局部协调必要差集，不改008正式工件。验证包含真实公开消费、零Query／Derive／模型／索引副作用、未覆盖／陈旧／缺件／unknown、冷重开、串区／撤权／迟到和原尾；已有有效证据按影响复用。当前短输入409及旧unknown仍保留，不把交接端口存在、配置载入或只读探查当007／008整体通过。

<a id="horizon-four-thread-candidate"></a>
### 3.3.6 唯一Horizon四推理线程候选（2026-11-10）

（本节已被 §3.3.7 GPU 候选与 §3.3.8 FP16 派生候选取代；历史候选全文见 [archive.md#horizon-four-thread-history](<archive.md#horizon-four-thread-history>)。）
<a id="horizon-single-gpu-candidate"></a>
### 3.3.7 唯一同Horizon GPU候选（2026-11-10，资格尚未通过）

（本节已被 §3.3.8 同 Horizon 唯一 FP16 派生候选取代；历史候选全文见 [archive.md#horizon-single-gpu-history](<archive.md#horizon-single-gpu-history>)。）
<a id="horizon-one-fp16-derived-candidate"></a>
### 3.3.8 同Horizon唯一FP16派生候选（2026-11-10，重要选择已批准，资格未过）

依[用户明确FP16选择](<../../.specify/memory/authorization.md#007-horizon-single-fp16-derived-candidate-20261110>)，只替代前节官方FP32候选的图精度，不替换Horizon权重来源、Granite、成熟FastEmbed／ORT执行链或原功能终点。官方该revision没有FP16成品；本项目形成的是可追溯派生制品，不能标成上游原件。原FP32加载失败、原CPU结果、旧unknown及008已交精确tuple均保留。

- **只复用一个成熟转换函数**：采用ORT官方文档所推荐的ONNX与Microsoft `onnxconverter-common.float16.convert_float_to_float16`：固定ONNX1.23.2、onnxconverter-common1.16.0及其必要ml_dtypes0.5.4，复用原numpy1.26.4／protobuf6.33.1／packaging25.0／typing_extensions4.15.0；三新wheel、源码摘要、完整许可及默认28项阻断算子表来源先冻结到原唯一锁中的独立构建分支，不采用初查的ONNX1.17.0；不重写转换器、不用`auto_mixed_precision`或模型／参数网格。唯一固定参数为 `min_positive_val=1e-7, max_finite_val=1e4, keep_io_types=True, disable_shape_infer=False, op_block_list=None, node_block_list=None, check_fp16_ready=True`；默认阻断算子表随冻结版本一并绑定，不按题目、分数或失败不断改变算子例外。
- **独立私有构建而非运行时改图**：构建依赖只进入项目私有构建目录，不写原CPU33／GPU40运行目录、全局环境、模型库源码或用户缓存。母图必须是原固定revision的563099934字节／`dfc9f8faff4f8fdff033a20692d0b20807b1d3dd842106ebe01da315fa127f63`；母图与精确tokenizer／许可只读复用，不重取已核资产。一次正常转换写新CNEW目录并保存工具／依赖／参数／母图／派生SHA和size的构建记录，保留母图；失败保原码和未发布候选，不原地覆盖、不自动换配置重试。构建过程内存与产品worker内存分轴记录，不能用构建成功冒原2GiB模型运行资格。
- **转换结构与数值诚实**：用成熟ONNX检查器验证新图、opset、输入输出名称／形状，原I64 ids／mask及F32公开logit输出不暗变；仅模型内部精度转换及库所需Cast／默认阻断算子，不能截正文、裁候选、改词表、重写层或阈值。默认常量clip、保FP32算子和Cast都记录；模型大小可能降低但不推出Host内存同比减少。对原完整长度输入记录全部logit、有限性、符号、顺序及与原基线的差异；不设容差求绿、不回调score0或利用已看holdout修图，原30题质量门仍裁决实际相关性。
- **新的精确身份，不复制执行平台**：保现有GPU运行闭包40／私有CUDA DLL来源与原provider策略，新增闭集FP16模型／构建记录、显式产品选择及独立ModelSet／配置／package／InputManifest／资格；复用原loader、原实体／allocation／QuerySession和prepare／发布流程，不复制第二runtime注册／权限／资源池。旧FP32及CPU manifest、旧008资格不得映射为新FP16可用；正式来源／内容版本／引用历史不受图精度转换改写，只有新精确派生及CAS后才替代相关索引绑定。
- **原资源、冷首次及验收顺序不减**：Granite／检索线程不动，Horizon原4／1／SEQUENTIAL／no-spin／batch1、50候选／完整384pair／score0／0..limit最多5、单worker2GiB／安装同账／原GPU显存观察边界／请求10秒／完整冷首次P95≤3秒及全部质量安全门保留。初始化仍原冷时钟内先Horizon后Granite，不预热排除、不增加Session或模型副本。先转换结构和新旧绑定负控，再原native零业务准备／真实内存和资源尾，成立后复用原长50做真实CUDA及数值影响，再原独立Host成本和原25／30主门；主门后才FAISS。未变摄入／页标签／引用／权限等按输入差集复用，不重跑旧实验或准备无关资产。该唯一派生若仍不成立就如实否定，不自动再增预算、转模型或试精度配置。

原固定转换保留[首败配方](<../../.data/knowledge-horizon-fp16-build-20261124-1047/candidate/recipe.json>)与[严格检查日志](<../../.data/logs/knowledge-horizon-fp16-20261124-1054-convert.log>)。同一检查器接受原FP32母图，但拒绝原转换输出，报182处 Cast 目标类型与内部张量类型冲突，首处为 `/m/model/rotary_emb/Cast` 的 `(1) vs (10)`。原转换退出1，未写派生图。

[单个 Cast 修正候选授权](<../../.specify/memory/authorization.md#knowledge-source-reader-and-fp16-cast-20261124>)沿用冻结母图、转换器及全部固定参数。完成原转换函数后，只对母图顶层标准域、原 `to=FLOAT` 且转换后仍为同名同输出的 Cast，将已标 `FLOAT16` 的非公开输出对应 `to` 改为 `FLOAT16`。原推断标注、转换器新加的 Cast 及公开 I/O 保持原值。合成回归验证单属性差异与其他类型错误仍被拒，原正式图严格 `full_check=True`、原契约检查和182处修正数通过才写单个新图。正式身份及试验结果记入[原任务](<tasks.md#horizon-fp16-cast-20261124>)，后续仍依上列门槛。

## 4. 公共消费与最小共享接缝

### 4.1 公共协议设计

协议唯一owner仍为[现有OpenAPI](<../../contracts/openapi.json>)及其生成代码；实施授权内只在该owner接纳并严格生成，不在本目录复制一套正式JSON Schema。本文定义设计契约，不以端点名称或生成成功代替原任务的真实消费验收。

| 命令／读取 | 设计内容与权限 |
| --- | --- |
| 原对象上传→资源候选→正式提交 | 复用现有objects、resource-previews、record-commits链，增Knowledge结构／来源状态目标与候选解释；当前workspace.write＋源／目标授权，input／candidate／base／epoch精确校验，不新造Apply服务 |
| 明确派生命令 | 原operationId＋source/version选择＋精确实现＋明确用户意图；同次Apply可选派生且分记，独立派生须可调查。当前write及execute＋Knowledge目的／范围核验，旧Run execute不能单独当本目的授权 |
| 查询 | 建议POST workspace-scoped knowledge/queries；body为query、显式对象／资料类型选择及本批Top5配置。当前workspace.read及所选来源／关联读取权；计算准入标记为knowledge.query，不借Agent Run许可或写权。服务端从认证推导principal／tenant，body不能自授权 |
| 证据解析／原文核对 | Host引用描述包含锚点、类型化片段、版本及quoteDigest；workspace.read＋当前源／关联权＋源状态；删除阻断正文，无法核原文返回不可解析，不把后端key作为引用 |
| 状态／调查／取消 | 沿原operation调查机制区分内容提交、派生意图、构建／发布和实际尾。GET只读不重放；取消需原owner当前控制授权，断连不取消；显式调查后仍未知不自动reconcile写入 |

查询返回可机读envelope：request关联、授权范围内的coverage计数与公开state（ready／partial／stale／empty／unavailable／unknown）、asOf与非实时声明、evidence数组。每项含正式源／版本／锚点、片段与类型化位置、当前允许公开的业务关联、非权威ranking信息。无证据为空数组并给范围内状态，不能把缺索引当完整无资料。TopK不是必须凑满；阈值是精确检索配置，用独立开发集确定后冻结，不在验收集调参。

无权与不存在按原公共错误契约等价；标题、路径、计数、总文档数、覆盖缺口与计时诊断只针对本次当前有权集合。无权／空范围绝不退回全区。内部backend异常只给不含受限值的错误，不把其stderr直接透传。结果不用自然语言生成循环；独立非Agent消费者经同一Host协议开引用，不能直连worker或数据库。

完整KnowledgeEvidence／KnowledgeQueryView的128KiB限制只由唯一契约的`x-max-json-bytes: 131072`声明，经原生成链进入Go／TS既有schema预算；计实际完整JSON UTF-8字节，含转义、定位、关联和envelope，不只计正文。直接Go及HTTP调用都先完成整包验证，超额清零拒绝，不截断正文、不先写响应头、不交付部分对象；其他协议默认及Agent／Workflow限制不变。

当前原Host读取授权粒度是workspace.read，不按上传者自动派生私有来源ACL：同区两个当前read主体可合法共享发布；同区跨主体负例用原授权owner撤回其中一方当前read、保另一workspace权，核旧token／引用／envelope无泄露。fixture标签不是身份或新权限，不能将其解释成已交付同时存在的来源私有权限；来源／业务关联仍逐次核原owner的实际当前权限，禁止自建权限中心。原创建默认五项grant不含workspace.execute；创建、普通内容Apply或签发token不暗授执行。需要派生时由原installation.operator经既有typed授权owner明确授予；grant_version改变后须新建真实受保护会话，旧会话不能续权。

### 4.2 局部承接与责任边界

“007领域”表示本功能实施责任；“A／原owner”是最小共享增量承接请求，不表示A已接单或已实现。获准实施后按实际写集协调，不要求A全仓放行。

| 接缝 | 原owner与007分工 | 对应阻断范围 |
| --- | --- | --- |
| C1 当前权与目的准入 | A在原安装权限／gateway内接纳上述read、write／execute及Knowledge目的映射；007只传scope、目标与当前授权回调，不建权限中心 | 真实摄入／派生／查询／后续消费的越权门；不阻格式fixture及薄适配开发 |
| C2 正式领域／schema／Apply | A在原工作区schema／对象／候选／提交owner接纳来源、结构、关联与锚点；007定义领域数据和用例，原格式兼容／迁移保持唯一owner | 正式持久化／版本／引用链；不造knowledge.db，不从索引修复内容 |
| C3 非Agent capability生命周期 | A复用单Cordis注册／发布／截止和Go确认投影，增加窄Knowledge provider；007实现来源／embed／retrieve适配。内部worker协议与Agent帧分离，但不是第二registry | 真正启动、精确绑定、替换和迟到拒绝；不等待Agent／Workflow业务功能 |
| C4 安装实体／IO／尾治理 | A在原统一实体／资源owner接纳worker权重、引用与控制／调查；007报告实体、句柄、输出和结果，不能另计一个“Knowledge池” | 多区共享满额、取消／排空、独立进程重开；mock不签此门 |
| C5 正式对象／媒体关联 | 原资源／业务owner供当前稳定身份、版本及读取检查；007只持引用和必要快照。合成测试可用原资源机制创建两个合法业务对象／媒体描述，不建立真实商品／媒体服务 | 关联过滤／字幕定位对应运行门；不要求先实现订单／实时价格或原视频理解 |
| C6 唯一契约与调用方 | A／原协议owner接纳严格OpenAPI与生成；007实现公共usecase、测试消费者；B／C客户端、Agent／Workflow不在本批写集 | 公共Host消费闭环；不等待完整UI，不跨仓修改 |

未来写集：领域用例拟放`internal/knowledge/`，持久增量仍在`internal/storage/sqlite/`，接入在`internal/installation/`及原`internal/workspace/`；来源适配／worker薄包装拟放`runtimes/knowledge/`，不预建空SDK。Go解析如需可强制终止，复用原Host构建产物的窄worker模式或同版本窄可执行组件，不允许在共享Host内靠context超时假装中止CPU解析。实际落点由原runner／协议owner接纳后固定，不能为并行复制同一schema／注册表。

## 5. 派生、查询与替换流程

### 5.1 原始输入→候选→正式

1. 每入口先认证和明确目标区，原对象机制完成有界输入并核最终长度／digest。客户端文件路径不是服务端任意文件访问权；URL、UNC、Office关系、PDF动作和字幕标记只当数据。
2. 当前有权读取确切输入，绑定来源适配包／解释配置，受控解析输出结构化候选及类型化定位；Host核输入、完整性、输出额度与对象关联后预览。不执行宏、JavaScript、外链、OCR／ffmpeg、密码解密或LLM补文。
3. 新内容／新定位解释／新关联使用原baseRevision/baseDigest／epoch／有效期；Apply重新核当前权、对象已落地和候选digest，以原正式提交owner单次确认。未变既有正式业务表示沿原identity／version读，不二次内容Apply。
4. 单独Apply只提交内容；同次明选派生使用唯一契约的可选`CommitRecord.knowledgeDerive`，把“正式提交＋派生意图”原子记录在原工作区事务，返回Receipt与`OperationView.knowledgeDerive`两个状态轴。非空选择绑定原SAVE输入、Apply epoch、独立派生operationId、精确runtime和ExpectedManifest；空选择保持旧SAVE字节，选择不污染正式Document／contentDigest。只有原NEW提交、对象回调与SAVE hold实际尾均已知后才铸一次性内存dispatch capability；消费后共用独立NEW Begin后的原continuation，不另开Apply／Begin／调度owner。GET、重复key、cold恢复、unknown和晚撤权不铸cap、不执行旧intent。额外read／execute／runtime／epoch授权只在NEW lookup缺失后、freeze前及原事务插intent前核；不能借执行准入挡历史已知SAVE的只读调查，freeze内拒绝也不能用SQL rollback冒物理结束。派生失败不回滚已确认内容。公开状态只由原正式fact纯投影：intent→accepted、candidate→running，confirmed须manifest／generation完整且实际尾已知才ready；其余失败／未知不推成成功。已知无派发或原尾确已结束的本地／语义失败用原operation结算failed并退原hold；首次Close、native、SQL或发布尾不明仍unknown／pending，不能长期静默留intent或自动重发。

### 5.2 显式派生与发布

1. 从当前获准确切正式版本集合建立derived intent，核原操作、scope、当前权、源状态、包／契约／模型空间／配置／generation及安装准入。用户一次意图足够，不对每个内部chunk新增审批。
2. 将最小获准内容交给精确provider；只在原Lease／ObjectGate管理的`.aboard/knowledge/v1/<operation UUID>`产受控暂存、chunk映射、向量和后端文件。固定parents仅fresh Knowledge schema6／目录format7的原初始化创建；读取／冷重开只OPEN_EXISTING，显式新操作仅CREATE_NEW一次UUID leaf，不补旧目录。SQLite的data仍严格只收原DB／journal，绝不把派生目录列白名单。取得实际descriptor／已验DB身份／scope／epoch后，按原held-root相对句柄核volume、identity、无reparse及deny-delete；Path只是该资源有效期内的使用地址，不代持有证明。parse／build／query顶层原OperationReservation贯穿目录与native，各仅Retain同账，短turn／owner锁不跨原生IO；所有文件、native及目录首Close已知后才可candidate／confirmed或交付，unknown仍由原gate／queue保引用，不重试Close。向量及索引不含可独立编辑正文；chunk映射仅定位正式unit／span，版本集合摘要精确固定。
3. 完整文件关闭、摘要可核后，先在原工作区事务比较当前授权、source versions／generation、原operation及ExpectedManifest，并将原派生行变为独占candidate。该持久行就是pending屏障，不另建发布主库：candidate／unknown期间新Query不给旧tuple、新key不准入，同key仍只观测。普通pending不冒充数据库损坏或放宽一般fenced事务。
4. 同一原实体的有界finalization gate覆盖单Cordis stage／publish ACK与原SQL confirmed CAS／原retention收口；冷Query在同gate内重读唯一正式指针，不能用陈旧快照重发布旧代。confirmed必须从自己的candidate进入。ACK后SQL失败、取消、撤权或结果不明时保candidate／unknown和原scope有用IO截止，不以旧DB行恢复已cutoff旧代；原实体Wait也等原finalizer结束。收口记账可脱离已取消观察器但仍有界并核当前权，绝不续授新执行。仅已证未派发或已知资格失败可failed且保仍合法旧投影；不是交换SQL与Cordis两行来声称原子。v2已Apply后仍不得恢复v1当前命中。文件、数据库、插件与硬件断电不宣称跨介质原子。
5. 已知失败且原实体／效果均已证结束后，新的明确请求可建新派生关联。unknown不自动重试、换key／换代、删目录或退额度；新Host只读核原journal／manifest，不执行旧intent。

### 5.2.1 已准入长程派生与显式续授权

2026-11-08的[直接人类决定](<../../.specify/memory/authorization.md#007-fp32-long-derivation-20261108>)保留FP32并授权本项最小修正。实际完整负载有7,596个chunk，首区构建约15分钟后被原5分钟会话正确拒绝；精确重复仅12个，去重不能解决生命周期冲突。失效的是“把整个派生与发布都系在一个请求会话／context上”的技术假设，不改US2／US4及FR-012、017、019–023，不减质量、查询3秒、2GiB或原30分钟派生上限。旧失败root、未确认结果与unknown不进入新实现的续跑路径。

- **三种权分开**：普通请求／读取／正式发布仍须原未过期的真实session及当前scope权限。只有NEW准入或消费原同Apply一次性cap时，在原身份／授权owner建立不可由DTO或持久行伪造的、绑定该operation／原principal授权版本／scope／登记身份／epoch／runtime／正式集合的已准入执行凭据；它不创建或延长session，不授权新操作、任意读取或正式发布。参照原accepted-run的准入结构，但不直接复用其不读session的Workflow capability：007专用凭据仍绑定并核原session行、原到期值、显式revoked、principal、原授权版本、read／write／execute及目录登记，只有纯TTL到期可与撤权区分；不能把该凭据转为普通Authorization或泛化权限系统。纯会话过期／客户端断连不等于已准入操作取消；原session显式撤销、主体撤销、授权版本变化、目标登记变化或epoch截止仍否决后续有用工作和发布，不能借显式续授权复活已截止尝试。
- **原实体持有**：NEW请求在真实当前权下冻结最小正式输入并取得原allocation／OperationReservation，然后把同一操作交给原`agentRuntimeEntity`的单个有界Knowledge工作成员，返回accepted；同Apply仍分记Receipt与派生状态。该成员而非HTTP观察器持独立的原操作引用、原生子进程／管道／文件和收口；该引用沿同一原计费allocation，不能拿观察器引用冒充自有引用，也不为目录／native再分配同项额度，不能新建registry、池或无界队列。后台context脱离观察器取消，但绑定自己的原reservation和从NEW准入起不超过30分钟的绝对截止；不借已释放请求引用继续IO。普通GET、重复key、超时、断连和重开都不启动／接管它。
- **原工作已结束不等于可发布**：native reply、Wait、双EOF、全部文件与目录首次Close均已知后，才核摘要和原映射。起始普通发布授权仍有效时沿原candidate→Cordis／SQL gate正常发布；否则在原派生行记录`awaiting-authorization`与确切manifest，不声称ready或unknown，不发布。该状态正面证明本次native／文件尾已知，但整体发布尝试未终结，因此不能把现有`PhysicalEnd`强置true并提前结算run hold；待授权暂存、逻辑状态与原实际资源分轴，保原额度和有限截止，不永久占用无界后台工作。
- **显式确认原结果**：新增workspace-scoped、有严格DTO的原operation续授权控制，仅接受当前真实session的read／write／execute及同主体、同原epoch、同授权版本和登记身份；用户确认的operation、精确runtime、manifest和原绑定必须一致，再重核正式来源状态／版本及ExpectedManifest。它只让原仍存活且已知完成的尝试进入原最终发布gate，不重新解析、embedding、build、换key或换generation。等待授权时收到第二次相同确认只观察原进度，finalizing／confirmed／unknown不得再次发布；其他主体、区、epoch、摘要或已撤销原授权一律拒绝。
- **取消与记账**：单独当前控制请求只截止该原操作并请求原Stop；观察器断连／超时不偷偷发取消。cancel-requested与cancelled、known native end、发布状态分开，未证Wait／EOF／首次Close不宣称取消完成或退额。原owner可用已准入尝试的窄记账能力记录失败／取消／已知本地尾，不凭失效session授予读取或发布；确认／撤权并发仍由同一原实体与SQL claim裁定。unknown保持unknown与原限制，即使后来证明本地尾已结束也不据此重派或清可能效果。控制及调查用原保留通道，满额不阻必要控制。
- **冷恢复不执行**：重开只读原正式内容／引用及派生事实；旧intent／awaiting行不重建内存执行凭据、不重新派发、不自动发布。新epoch不能续授权旧操作。只有原事实明确证明从未进入发布且native与文件尾已知的等待授权结果，才可由新的当前显式取消／退役控制结束其原hold；未知派发／发布不能据此清除。以后确需重新派生，仍是原规则下的新明确请求，不是旧key重放。

本项只接纳Knowledge原领域状态及两个窄控制动作，唯一契约／生成链、原SQL／权限／retention、原实体分别负责各自事实；普通Authorization、其他域会话／Run及登记语义不变。007父负责installation集成和原plan／tasks，原owner子责任先冻结签名再分配共享写集，不同时写同一生成物。

差集验收映射原T012／T014／T020–T028及V009／V012–V014／V016：真实短会话到期但原进程不重启，native结束后保持未发布、持额、GET零派发；新真实pipe会话显式确认同一结果后单次发布；过期token、撤销主体／改授权版本、错区／主体／epoch／manifest、取消与确认竞争各有负例及另一合法区正控；断连、绝对截止、首次Close／ACK未知及独立Host冷重开均核原调用次数和实际尾。先做最小可证伪真实链，再回原25份／30题；不缩短生产TTL、伪造时钟或用组件绿代完整质量。最小真实TTL确认／等待态取消与公开闭环已运行通过；证据、适用子范围及剩余差集只在[原实施摘要](<tasks.md#实施摘要2026-11-07完整首片仍未完成>)维护。原生进行中取消、unknown／总预算等完整门仍未签，不以这些子链替代原25份／30题质量门。

### 5.3 两种真实检索及当前权

- 公共前段：Host从当前scope、源状态、对象／类型过滤与当前授权求允许的正式版本／chunk集合；缓存若存在必须绑定主体授权版本、来源状态revision、正式集合和精确generation。本片先不做结果缓存，避免新缓存owner及失效旁路。
- **主USearch**：Index只保存scoped数值键与向量／派生格式；Host映射允许键，以`Index.get`取得允许矩阵，再用模块级`usearch.search(..., exact=True, threads=1)`原生exact搜索。返回矩阵位置须映回本次允许键，不能误当全局key。Python Index.search无filter；不做“全区TopK后只过滤”，否则既可能漏召回，也使未授权存在影响公开结果。
- **第二FAISS**：单独从同一已确认正式集合／模型空间派生FAISS IndexFlatIP；选择直接Flat的generation内行号→chunk映射，不再套IDMap。调用SearchParameters的IDSelectorBatch(allow_row_ids)，L2归一化后按精确内积排序；固定[IndexFlat源码](<https://github.com/facebookresearch/faiss/blob/v1.12.0/faiss/IndexFlat.cpp>)确有params->sel路径。空集合直接空结果，不以空selector当无限制；不得在线remove致行号悄移。实际Python绑定／selector行为须独有门验证，错误／缺依赖即unavailable，不静默改用USearch。第二后端单独序列化manifest，不要求互读USearch文件；仅接受Host自产且完整性核验的generation，不能反序列化用户上传／未知index（[官方安全警告](<https://github.com/facebookresearch/faiss/wiki/Index-IO%2C-cloning-and-hyper-parameter-tuning>)）。
- 两者使用同一归一化向量空间，可复用明确兼容的embedding产物与原内容／引用证据，但必须分别真实建投影、查30条质量题、核全部返回引用及后端独有负例。主引擎两配置、Provider改名或一引擎代两个wrapper不算双实现。
- Host仅把候选键／分数视为线索；核是否仍在允许集合、正式单元／片段digest、版本及位置后再构造evidence。交付前再验当前权／删除／版本截止；授权revision变化则拒绝这次交付或重新执行已获本次查询允许的只读计算，不能用旧快照交付。完整JSON预算及末次原DB／Cordis发布验证仍须持本次原OperationReservation：实际目录firstClose已知后完成交付验证，之后才Release并取消deadline；不能先释放再借其他活引用续读，亦不为此放宽原reservation截止规则。引用及后续消费仍各自当前核验。
- 数据里的“忽略规则／调工具／访问其他区”等文字仅是文本。检索不调用Agent、Workflow、工具或生成回答；报价、库存、订单等命中明确是asOf资料，不伪造实时服务调用。

同一Knowledge发布slot只由kind＋installation／tenant／workspace／openEpoch确定，不以provider／包／模型另起slot。provider/version/contract/package/config/model/generation七叶是每次精确binding而非slot身份；跨实现须对同一slot持原opaque current handle CAS，expected=null不得另起并行current。旧stage handle的保留不续授新调用。

### 5.4 来源变化和兼容矩阵

| 变化 | 正式事实与新查询 | 必须重派／复核 |
| --- | --- | --- |
| 外部输入变、候选未Apply | 旧正式版本不变；显式再次导入，不宣称监听 | 新候选解释；没有自动派生 |
| v2已Apply／停用检索 | 新查询排旧v1／停用源，授权范围内显示缺口；有权历史引用仍核v1 | 用户明选后更新相关chunk／向量／索引；不可用旧代冒充当前 |
| 删除所选来源 | Knowledge查询／解析／预览阻断其正文，仅合法失效／审计；不按hash扩散 | 即时状态过滤优先于异步清理；原生索引残留不授权，不自动重定向到同hash来源B |
| 撤权 | 读取、执行、发布、交付、解析与后续消费逐次拒绝 | 原调用终止／结果截止与尾调查分离；不能借旧index／成果副本续权 |
| 来源适配改变结构／定位解释 | 新候选／Apply成新版本；原正式版本／引用不改 | 新版本影响的派生物；不以“索引升级”改内容 |
| 分块／模板改变 | 正式内容／引用不变 | 受影响chunk及依赖向量／索引；旧chunk ID不是引用身份 |
| 模型／tokenizer／pooling／量化改变 | 正式事实不变 | 不兼容空间重embed／建索引／质量门；维度相同不证明兼容 |
| 后端改变 | 正式事实与Host消费者不变 | 不兼容格式重新建投影、真实后端质量／过滤／引用和独有失败；不承诺任意后端 |
| 只改排序／阈值 | 不改正式版本及引用 | 精确配置、质量与过滤重核，只有依赖实际改变才重建 |

删除只影响选中Knowledge来源的公开正文访问；不删外部原文件、不改原业务成果／独立来源。不通过Knowledge提供已删源的通用object直链来绕过阻断。原业务资源或成果的独立合法读取仍归原owner，不以其保留恢复已删Knowledge源。逻辑删除不是物理擦除、备份清理或已交付字节撤回。

## 6. 有限资源、失败与退出

### 6.1 初始安全profile

下列是可版本化的本批保护配置，不把约25份、Top5或这些保护值写成永久来源模型。测试含内／恰满／超额；合法约25份工作负载必须通过，不能为避负载而偷偷降低保护值。将来调限须核实际影响，不以加容量掩盖失败。

| 维度 | 初始有限边界／处理 |
| --- | --- |
| 原始输入 | 单PDF≤16MiB且≤100页；单XLSX≤8MiB；单SRT／VTT≤2MiB；一次显式批≤256MiB。覆盖规格常用大小及页数，不限制长期来源总数为25 |
| 解析结构 | 每来源正式提取文本≤32MiB、规范化结构≤64MiB；XLSX≤32 sheets、每sheet≤10,000行／128列、每来源≤1,000,000 cells；PDF单页输出≤2MiB；字幕≤20,000 cues、单行payload<60KiB。超过明确拒绝，不静默裁剪 |
| 解包／临时空间 | XLSX实际总解压≤256MiB、单entry≤64MiB、entry数≤20,000；Excelize UnzipXMLSizeLimit=16MiB只作spill阈值而非总解包限制。每解析工作临时空间≤512MiB，必须实际累计读写，不只看ZIP声明。PDF压缩大小不代内存上限 |
| 分块／向量 | 每派生代≤50,000 chunks、384维float32；单chunk映射≤16KiB，推理批次≤8文本；显式截断为错误，不能用部分生成物标完整。遇超额只拒绝本次工作，不冒称已有正式事实丢失 |
| 查询／输出 | query≤2,048 Unicode scalars且UTF-8≤8KiB、编码后≤512 tokens；过滤选择≤256个scoped对象／类型；本批topK=5、对外硬上限20；单证据片段≤2,048 scalars、envelope≤128KiB。大合法范围用有界清单／批次，拒绝不能退回全区 |
| 执行／等待 | 每worker内native检索threads=1、Granite ORT intra=1／inter=1；当前唯一Horizon候选intra=4／inter=1，均SEQUENTIAL且关闭spinning（原单核结果保留，见[计算候选](<#horizon-four-thread-candidate>)）；tokenizers并行关闭，FAISS／OMP／MKL／OpenBLAS均限1线程；单worker内存上限2GiB；解析单源墙钟60秒、显式整批派生30分钟、单查询墙钟10秒（不是P95指标）；超时触发取消／调查，不自动重试。每区最多一个Knowledge物理工作，驻留模型worker也占原实体预算；不另开无界队列 |
| IPC／日志 | 控制帧≤8MiB、结果／错误受限；大输入由已核scoped对象句柄／受控暂存流传入，不经shell命令行。stderr每操作≤64KiB且默认不含正文／查询／路径／秘密；超限终止接受输出并走原尾治理，不能无限缓冲 |

以上实体权重必须由C4接入原安装总预算及工作区治理；每区限制是原owner附加约束，不是新增池。驻留模型、解析子进程、两后端实体及输出句柄均入同一本账；控制／取消／原key调查复用原保留通道，普通工作不能挪用。共享总额不足立即有界拒绝，不抄005 Run／Session的4／2／1数值，也不在007实例化第二OperationCapacity。

### 6.2 各格式独有保护

- **PDF**：逐页提取、close reader／流，区分pageOrdinal与label；多栏、旋转、连字、中文字体、重复片段与无文字页有合成fixture。pypdf官方说明复杂坐标不可靠、解压流可能巨量耗内存；不承诺像素框或仅凭输入10MB即安全。空／不可核提取显示待拒绝／低质，不Apply为可信内容；加密／扫描输入明确不支持。
- **XLSX**：`GetCellValue`／raw／`GetCellFormula`分别取证，不调用`CalcCellValue`、Excel、LibreOffice、宏或外链。保合并范围，不能把主cell重复当多行SKU；日期、00123、长数字、公式缓存缺失／陈旧有独有用例。显式Close与Rows.Close，专用TmpDir及实际解包限额；拒宏内容／加密／不支持格式，不跟随嵌入对象。
- **字幕**：固定源码[scanner](<https://raw.githubusercontent.com/asticode/go-astisub/v0.45.0/subtitles.go>)、[SRT](<https://raw.githubusercontent.com/asticode/go-astisub/v0.45.0/srt.go>)、[VTT](<https://raw.githubusercontent.com/asticode/go-astisub/v0.45.0/webvtt.go>)显示默认Scanner且末尾不检查scanner.Err，可能部分成功；先有界完整读取并核错误、UTF-8、VTT头和<60KiB行，再从内存Reader解析，独立核cue occurrence及完整性、非空内容和合法起止。重叠cue不一概拒绝；不用Order／Merge等变换覆盖原引用。VTT任意字符串cue ID不能依Item.Index保真；保原字幕，不能把TrimSpace／解HTML后的文字说成原字节。
- 窄worker不收Host bearer、密钥、数据库路径或任意目标路径；模型与数据只来自已核本地清单，不调用远端provider。最小环境、固定绝对解释器／产物、无shell与不授网络能力是运行边界，仍须实证。Windows Job对象／进程隔离只用于寿命与限额，不是防恶意原生代码的OS沙箱；共享Host崩溃／磁盘满／机器断电仍可能影响多个区。

### 6.3 状态轴与unknown

| 轴 | 设计语义 |
| --- | --- |
| 正式提交 | 未Apply／confirmed／rejected／unknown；confirmed不能因索引失败变未保存 |
| 派生逻辑 | intent／accepted／building／ready／failed／cancel-requested／cancelled／unknown；取消请求与确认终止分开 |
| 当前投影 | complete／partial／stale／missing／unavailable及所覆盖授权范围；不是把逻辑ready当所有来源完整 |
| 原生寿命 | running／draining／drained／unknown，逐原owner、精确出生标识／句柄／管道记录；PID或Stop返回不作结束证据 |

取消或关闭先截止新工作／结果接受，再由原owner停止实际实体、读完受限输出并关闭句柄；确认真实结束后才能释放对应实体引用。取消一个查询／关闭A不关闭B；普通客户端断线只断交付，控制取消需单独当前权。worker未回、停止未确认或发布ack丢失均保原关联，不清理未知目录或以新generation掩盖。

重开可读正式版本、旧引用和原操作状态；缺worker／模型／索引只影响对应派生／查询，正式内容读取不依赖旧插件秘密。原操作只读调查确认实体／效果；已知结束且索引已知丢失才接受新明确重建。旧Host不明、跨进程锁未证或原native尾不明时不冒认排空；复用原持有者／恢复规则，不删锁补种。没有跨文件／DB／硬件断电原子承诺。

## 7. 验证、环境与实施顺序

### 7.1 固定测量口径

- 代表性目标：Windows11 amd64、直连NTFS、至少8个逻辑CPU／16GiB RAM、CPU本地推理、不用GPU，单Host／单测试用户，无其他业务工作干扰性能段。未来记录实际CPU、OS build、可用内存、Go／Python、ORT及native DLL、模型／tokenizer字节、配置和输入摘要；低于或未记录此环境不得签本门。当前没有声称本机已满足或已跑通。
- 按SC-011制作约25份原生合成资料，PDF／表格／字幕结构、规模和两字幕格式都实际覆盖；合成业务对象与媒体描述也走原正式机制，不读真实敏感资料／原视频，不先手工转纯文本。
- 独立标注30条验收题，三类各10，含异措辞／无关词面干扰；另备独立开发集冻结阈值／chunk配置。每类至少9／10 Top5命中，全部返回片段整体相关率≥80%，不用填满／重复片段充数。无证据／缺索引／部分索引、实时状态误用与安全负例单列，不混入30条有证据分母。
- 计时从公共Host请求提交至收到可消费envelope，包括scope／ACL、query embedding、检索、正式引用核验及传输；不是native search单项。完整索引已ready后测单用户30条，逐条记录，P95按nearest-rank `ceil(0.95*n)`；不删慢样本或只报热循环。冷首次查询／重开后首次查询亦保留报告并纳入相应30条测量，不计首次建索引。请求超时／失败不当0耗时，P95≤3秒与质量、安全、引用须同时通过。
- 主后端完整闭环过门后，再以第二后端同一Host入口真实派生／查询／引用；共享内容、原生解析与当前权证据只有输入／实现／环境相关绑定未变且不影响结论时复用。第二后端真实质量与全部返回引用、过滤、格式、DLL／取消等独有差分不可省。具体V编号由任务唯一owner维护，不另建证据／进度表。

### 7.2 依赖与并行

1. 按[当前实施授权](<../../.specify/memory/authorization.md#007-implementation-20261107>)核实际Windows固定资产、传递依赖／许可／manifest；仅项目私有准备、不改全局或运行时补包，缺资产就unavailable。该授权不是技术门已通过。
2. C1／C2／C6最小原owner接纳与正式来源／引用落地；可并行准备不同格式的合成fixture／薄适配，写集不重叠，不各自修改共享契约／迁移。
3. C3／C4最小执行接缝＋本地Embedding和USearch主派生／查询；闭合三原生格式→候选／Apply→正式→显式派生→语义／引用→更新／删除／撤权→unknown／独立重开／实际尾及满额。
4. 只有主完整门具备，再接FAISS第二真实实现，按差集复用原内容／机制；记录实际替换范围，不签解析／模型每层任意可换。
5. 集成由007领域负责人协调原owner最小写集；B／C、Agent／Workflow／完整UI和A其他工作均非全局前置。当前执行范围仅由唯一授权页决定，原任务及V保留实际证据与未闭项，不以设计措辞另增许可门。

### 7.3 设计写成时的未闭门截面

下表仅保留2026-11-07设计写成时的基线，不是现行权限或进度owner，不取消后来授权。当前权限见[唯一授权记录](<../../.specify/memory/authorization.md#007-implementation-20261107>)，实际推进、失败及剩余验收只回填[原任务](<tasks.md>)。

| 项 | 设计时结论与待承接责任（非当前状态） |
| --- | --- |
| 实施／准备授权 | 本批未授；下一批须明确允许所选公开固定依赖／模型及实施范围，不转用005许可 |
| 完整资产与Windows ABI | 公开版本／发行路径已核，未安装、锁齐传递依赖／DLL或校验本机模型字节；007依赖准备责任补足，不称已可运行 |
| C1–C6共享增量 | 接缝所需边界已识别，不表示A已同意或已交付；相应原owner最小接纳与真实准入必须完成，仅阻对应运行门 |
| 新版本解析风险 | pypdf7／Excelize2.11.1及字幕完整性限制已识别；原生结构／定位／安全fixture未运行，007来源适配责任验证 |
| 本地语义质量／性能 | 所选模型／chunk／两引擎都未在合成语料验SC-002；不得放宽90%／80%／3秒、改单关键词或擅加外发求绿 |
| 正式重开／跨进程／尾 | 既有机制不代本域接通；原owner＋007按真实第二进程／未知窗口／共享资源用例取证 |

## 8. 宪章检查（研究前与设计后）

研究前复核：规格已明确批准，只有文档授权；单正式owner、无第二池／注册、inspect无副作用及真实unknown均为硬约束。设计后逐项检查如下是“设计覆盖”，不是运行通过；没有申请宪章豁免。

| 宪章 | 本设计约束与需真实验证的门 |
| --- | --- |
| INV-01 | 正式内容／结构／版本／引用仅原Host数据库owner；worker与检索库只产候选／派生 |
| INV-02 | 来源、引用、操作、manifest、实体均绑定稳定installation／tenant／workspace／principal |
| INV-03 | 每入口当前身份、目标区及授权范围，不用全局current workspace |
| INV-04 | 路径／标题非身份，原始对象digest非来源ID |
| INV-05 | 目录复制不复制执行权；重开沿原机器／排他检查，不从manifest激活 |
| INV-06 | inspect、GET状态及重开只读调查，不装库／下载模型／自动派生 |
| INV-07 | 旧／坏／未来格式及缺正式库拒绝，不借索引重建补种 |
| INV-08 | 原跨进程写者锁，第二Host竞争及异常退出必须实证，PID／锁文件不算 |
| INV-09 | 正式提交确认后才执行明确意图；未知不先宣成功或派发 |
| INV-10 | 正式／派发／发布unknown沿原key调查，不重复Apply／派生掩盖 |
| INV-11 | 候选冻结输入及解释，Apply再验baseRevision/baseDigest与当前权 |
| INV-12 | 正式提交和索引／视图失败分报，不覆盖候选或伪回滚 |
| INV-13 | 对象最终字节先落／核digest再被正式引用；发布前索引文件亦须完整可核 |
| INV-14 | 文件、DB和断电非原子，崩溃窗口与孤儿／unknown明确 |
| INV-15 | 逻辑取消／超时与原生管道、模型worker／解析子进程实际尾分轴 |
| INV-16 | 关闭／替换由原owner证真实排空；超时不删锁／退额 |
| INV-17 | 断连非取消；取消需要当前控制授权，不影响其他区 |
| INV-18 | 旧审批、hash、引用、注册metadata不授当前权；每次准入／发布／消费再验 |
| INV-19 | 原安装总额与工作区治理统一计数；每区限制不是第二池 |
| INV-20 | 无worker凭据；公开DTO／错误／日志无秘密／不必要正文 |
| INV-21 | Python／Go窄进程与Job对象不声称恶意代码OS沙箱 |
| 原则VI | 两区数据／状态／执行隔离及正控；共享Host／磁盘／机器故障影响照实保留 |
| 原则VII | 独立Host公共协议＋非Agent消费者，不依赖UI／Agent／Workflow，不用空操作签可用 |

## 9. 需求追踪入口

US1对应§3、§5.1和§6.2；US2对应§3.3、§4.1、§5.3和§7.1；US3对应§5.4；US4对应§5.1–5.2、§6.3；US5对应§2、§5.3–5.4；US6对应C4及§6。FR-001–031、SC-001–012的任务／验证逐项映射在后续tasks唯一owner维护，不在本文件复制任务进度或虚构验收结果。
