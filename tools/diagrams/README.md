# 项目级 Mermaid 架构图工具

只服务[两张架构图](<../../docs/architecture/README.md>)，不是 Host/Workbench 的业务依赖或新的架构权威。图源 `.mmd` 唯一，SVG 是派生预览；不自动删源，不用在线编辑器或远程渲染服务。

## 已固定的输入

- [第三方 Skill](<../../.agents/skills/mermaid-diagrams/SKILL.md>)：`softaworks/agent-toolkit`，完整 commit `3027f20f3181758385a1bb8c022d4041dfb4de84`，MIT；原上游文件未改。文件 Git blob / SHA-256 清单见[来源记录](<../../.agents/skills/mermaid-diagrams/UPSTREAM.json>)，许可证见[上游 LICENSE](<../../.agents/skills/mermaid-diagrams/LICENSE>)。
- [独立依赖清单](<package.json>)固定 `@mermaid-js/mermaid-cli@12.0.0`，[依赖锁](<package-lock.json>)固定实际依赖及 registry integrity；不修改业务 manifest/锁。CLI 本身要求 Node `>=22.13.0`，本次使用既有 Node `24.22.1`。
- [渲染配置](<mermaid-config.json>)使用基础 flowchart、确定性 ID、固定形状随机种子、严格模式、本地系统字体。中文字体须在渲染机/阅读机可用，不能仅凭语法检查保证各平台排版一致。
- [C4 项目约束](<../../docs/architecture/AGENTS.md>)优先于通用 Skill 示例：不采用实验 C4/architecture-beta、联网图标、全局 npm 安装或在线编辑器；图的含义必须回到原设计核对。

Skill 安装在 Host 项目 `.agents/skills/mermaid-diagrams/`，不是全局安装。2026-10-30 已在一个新 Host 子会话实测：技能目录包含 `mermaid-diagrams`，且 `skill` 加载成功，基础目录与本项目一致。此结果不代表旧会话已刷新；父协调目录和 Workbench 不递归聚合此技能，也不冒称当前父会话已有该可调用名称。本次绘图同时显式读取原 Skill 及相关引用。上游 CLI 命令示例按旧版本撰写时可能失效，以本工具锁定版本的实际 `--help` 为准。

## 安装：明确的局部联网操作

从 Host 仓库根运行；使用已有受支持 Node/npm，且 npm CLI 应与该 Node 位于同一发行目录。缺环境时报错，不自动安装全局工具。

```text
node tools/diagrams/install.mjs install
```

[安装器](<install.mjs>)仅把本目录清单/锁复制到 ignored `.data/tools/mermaid-cli/` 后执行 `npm ci --ignore-scripts --no-audit --no-fund`；缓存仅 `.data/cache/mermaid-npm/`。禁用依赖生命周期脚本及 Puppeteer 自动下载浏览器；不修改全局配置，不自动升级 npm。初次依赖获取需要网络，完成后本地渲染不调用远程绘图服务。未执行依赖安全认证或漏洞审计，不把锁与禁用脚本当成完整供应链证明。

`node tools/diagrams/install.mjs lock` 仅用于首次生成缺失的锁；已有锁时拒绝覆盖。以后升级需明确复核版本/依赖差异及授权，不用浮动 `latest` 更新。

## 出图与一致性检查

```text
node tools/diagrams/render.mjs --write
node tools/diagrams/render.mjs --check
node --test tools/diagrams/test-tools.mjs
```

[渲染器](<render.mjs>)只读取固定两份本地图源。`--write` 真正渲染 SVG/PNG 后更新两份派生 SVG；`--check` 重新渲染并逐字比较当前 SVG，不改图源或派生 SVG。参数错误、缺工具/浏览器、锁不匹配、渲染失败或派生图过期均返回非零，不自动下载或回退成假图。

Windows 默认使用已有 `C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe`；其他位置通过当前进程的 `MERMAID_BROWSER` 指定，不写全局环境。仅用全新 ignored browser profile 渲染本地合成架构文本，不打开产品/个人浏览器页面，不连接 Host。保留浏览器原安全机制，不传 `--no-sandbox`、不放宽网页安全策略；相关参数不能代称 OS 安全沙箱或网络隔离。

所有渲染 PNG、进程专用浏览器配置/profile、stdout/stderr 与 SHA 报告写 ignored `.data/logs/architecture-mermaid-20261030/render-<timestamp>-<pid>/`，不覆历史。CLI 12 使用 `--size`，不是旧 `-w`；首轮参数失败日志保留。SVG 不嵌入外部图片/脚本/HTML foreignObject 或字体文件；图中的中文仍依赖阅读环境字体。

## 检查结果的含义

- 图源与规则检查：只证明声明的基本语法/受控输入范围，不自动证明架构语义。
- 实际 CLI 渲染及 SVG 一致性：证明当前工具、图源、配置与浏览器的组合，不能替代视觉阅读。
- 视觉检查：另看 PNG 的中文、节点边界、箭头标签与遮挡，保留实际观察，不假称跨平台/所有 Markdown 宿主均通过。
- 原文档守卫照常执行，既有业务任务整行红灯如实保留，不换 base/模式/筛源求绿；本工具不加入或修改旧 CI 门禁。
- 不触发业务构建、产品测试、真实 Host/native/工作台联合或发行；不提交推送，不重签冻结包。
