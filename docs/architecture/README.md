# Aboard 架构图：先看职责，再看信任边界

**结论：Workbench 负责让人操作，可信本机客户端负责受控连接，Host 负责权限与正式事实。** 两张图用于理解已有架构，不是新增产品方案，也不证明整套产品已实现或验收。

本页为两图的唯一索引，图源由 Host owner 维护；Workbench 只引用，不复制图源或另建架构/进度权威。依据核对时点：2026-10-30。当前实现、限制及失败只查 [Host003 原任务](<../../specs/003-m6-client-integration/tasks.md#current-state>)及 [Workbench 原任务](<../../../aboard-workbench/specs/001-workbench-m6-ui/tasks.md>)，不在此复制进度。

## 图一：各部分负责什么

![Aboard 协作职责图：用户通过 Workbench 与可信本机客户端操作 Host，正式状态与对象由 Host 管理](<system-landscape.svg>)

[打开完整图](<system-landscape.svg>) · [查看可编辑图源](<system-landscape.mmd>)

- **Workbench**：浏览器里的 React 静态应用，负责显示、编辑草稿及明确操作，不是生产 Node 服务。
- **可信本机客户端（native）**：向受控页面交付静态包、登记页面，并通过有限桥转接明确允许的动作。
- **Go Host**：独立工作区内核，拥有当前授权、正式提交及生命周期。
- **SQLite / 不可变对象**：前者管理正式状态、版本、引用，后者保留原始字节；两者不是两个可独立写入的主库。

这是一张借鉴 C4 景观表达的职责辅助图，附带正式存储归属提示；不是严格单一层次的系统上下文图。对象被画出不表示当前客户端已经开放附件、历史或全部 AI 能力。为保持可读，未展开安装级身份/容量、其他客户端及未来 Provider/插件。

## 图二：请求怎样跨过信任边界

![Aboard 运行信任边界：浏览器先经过 native 的同源有限桥和 Connection，再由独立 Host 验证授权并操作正式存储](<runtime-trust-boundary.svg>)

[打开完整图](<runtime-trust-boundary.svg>) · [查看可编辑图源](<runtime-trust-boundary.mmd>)

1. 浏览器只向自己的同源有限桥发送登记与有限动作；页面材料不是 Host 授权。
2. **桥的 HTTP listener 位于可信 native 客户端，不是 Go Host 的业务 listener。** 桥只处理既定动作，不是任意 URL 或业务 API 代理。
3. native 的可信 Connection 对独立 Host 使用 TLS 1.3；先核精确证书 pin，再发送 Host bearer。
4. Host 根据当前主体和工作区重新校验权限，随后管理正式数据库与对象。

本图是运行/信任边界辅助视图；native 内两个 `[Component]` 是内部组件，不是独立部署容器。外部应用与数据存储保留各自类型，因此不把它冒称为纯 C4 Level 2 容器图。箭头只表示请求/读写方向，未展开响应、事件、真实 React 提交、独立 ACK、恢复和退出时序；这些仍查原设计。

### 必须保留的限制

- renderer 不持 Host bearer，不直连 Host 业务 API、数据库或对象，不产生第二 writer。
- pageId、CSRF、短时页面登记材料与 Host bearer 各有用途，不可互换。
- 前端缓存/草稿不是正式事实；native 的私有 journal 也不是业务结果库或另一授权者。
- 图不是 OS 沙箱声明，不承诺全部故障互不影响，不代签安全、完整联合、用户或发行验收。

## 图例与依据

`Person` 是使用者；`Browser/Native application` 是运行应用；`Software system` 表示 Host 职责整体；`Component` 是所属应用内部组件；`Data store` 是数据存储。C4 的 container 指应用或数据存储，不等于 Docker、Git 仓或 React 库。实线为标明含义的交互/读写，虚线为关联引用；边框为注明的信任/职责分组。文字与类型已经表达含义，颜色只帮助阅读。

| 图示断言 | 原始依据 |
| --- | --- |
| Host 单一事实、数据库/对象归属与独立引擎 | [宪章 I、III、VI、VII](<../../.specify/memory/constitution.md>) |
| 两仓职责、文本闭环和当前非目标 | [Host README](<../../README.md>)、[003 spec](<../../specs/003-m6-client-integration/spec.md>) |
| native 自己的 loopback listener、有限桥、Connection、TLS/pin/bearer | [003 plan：连接/桥冻结与 StartBridge 设计及局部组合记录](<../../specs/003-m6-client-integration/plan.md>) |
| SPA、前端内存、renderer 无 bearer 与第二 writer | [Workbench 架构索引](<../../../aboard-workbench/documentation/architecture.md>)、[权限边界](<../../../aboard-workbench/documentation/permissions.md>) |

## 怎么维护和重新出图

先改两份 `.mmd` 图源，再按[项目渲染入口](<../../tools/diagrams/README.md>)重新生成 SVG 并检查。SVG 是派生预览，不另行手改；PNG 视觉检查图与运行证据只留 ignored 日志。图源、来源和变更需要一起评审，不用“渲染成功”推断业务正确。

本地规则见[本目录维护边界](<AGENTS.md>)；第三方 Skill 及锁版本、局部安装、实际渲染命令见[工具说明](<../../tools/diagrams/README.md>)。本次只使用基础 `flowchart`，不用实验 C4 专用语法、远程图标或在线渲染器。

官方方法来源：[C4 diagrams](https://c4model.com/diagrams)、[notation](https://c4model.com/diagrams/notation)、[review checklist](https://c4model.com/diagrams/checklist)。概念按 Simon Brown / C4 Model、CC BY 4.0 署名引用；图的节点和关系是本项目基于原工件的独立表达，未复制示例图。
