# 010-self-hosted-workbench 历史档案

> 只读：历史原文；不是当前需求、设计、派单、权限或进度 owner。归档日期：2026-11-26。当前入口：[spec](<spec.md>)、[plan](<plan.md>)、[tasks](<tasks.md>)；权限唯一见[项目授权记录](<../../.specify/memory/authorization.md>)。原失败、unknown 和未验结果不因迁移改变，当前有效义务仍由原 owner 承接。

## 迁移索引

- [tasks-stage1-historical-handoff-evidence](<#tasks-stage1-historical-handoff-evidence>)

<a id="tasks-stage1-historical-handoff-evidence"></a>
## 归档单元：tasks-stage1-historical-handoff-evidence

[原位置](<tasks.md#计划第-1-步--历史交接证据>) · [现行入口](<tasks.md#host-stage-2-local-evidence>)

<!-- specs-archive-unit: {"archived":"2026-11-26","body_sha256":"e23f516906e64688d63c46c5eff9d3528da4d3e433490c0a35f3b8d27f8149f9","current":"tasks.md#host-stage-2-local-evidence","id":"tasks-stage1-historical-handoff-evidence","reason":"本节标题“历史交接证据”，正文明确“上述 WSL 演练、MiniNet v2 归档与 verify-agent（UID/GID 1007）属于历史方案。当前交接使用 ai-worker（UID 995、GID 985）…计划第 1 步完成”，为已被当前 ai-worker 交接取代的历史方案证据。","source":"tasks.md#计划第-1-步--历史交接证据","source_sha256":"e23f516906e64688d63c46c5eff9d3528da4d3e433490c0a35f3b8d27f8149f9","version":2} -->
<!-- specs-archive-body: tasks-stage1-historical-handoff-evidence -->
```text
### 计划第 1 步 · 历史交接证据

项目 Go runner 使用 `-TargetOS linux`、固定 Go 1.27.2、amd64、CGO=0 及兼容输入完成 Host 正式构建，退出 0。最终二进制 SHA-256 为 `9a9ef962925f44e0048251bf9bda2e7e49a773ef048c8dc7bd9371f8de4b5ac0`。命令、源码与依赖指纹保存在 `.data/logs/host010-production/readonly-lock/build-evidence.json`，SHA-256 为 `87596bf3efb0ffe4baa68b77f6002b51f4f05c304cbfdc7f83dfa1f9d54f9f14`。缺少 Linux 入口时的原始构建失败保存在 `.data/logs/host-010-native-entry-diagnostic.md`。

同一二进制在 WSL Ubuntu 的非特权用户和 ext4 上通过补充演练。第二写者以 `writer_busy` 退出 1，监测窗口内无写入事件，前后内容摘要与元数据一致。第一进程仍可保存，TERM 排空后退出 0。冷启动按原安装和工作区身份读回两条合成资源，再次排空退出 0。记录见 `.data/logs/host010-production/readonly-lock/aboard-010-wsl-i4qouwvi-evidence/evidence.jsonl`。首轮竞争窗口的 `host.lock` 写模式关闭事件及当时首进程停止状态 `unknown` 保存在 `.data/logs/host010-production/aboard-010-wsl-fcue5wme-evidence/evidence.jsonl`。改用只读方式打开既有锁后，同一检查通过。

MiniNet v2 操作包位于 `.data/logs/mininet-wb138/v2/mininet-wb138.tar.gz`，归档 SHA-256 为 `434d284913c6f4ba687ec03cf582f07fc09f2e2be00e9ee503d5fc7918fd7e67`。本地已按包内说明复核解包、成员校验、ELF 执行权限与目标配置。归档中的 ELF 与三份验证脚本均与上述 WSL 演练输入同指纹，构建记录与上述 SHA-256 一致。

V001 构建和受影响的 Windows 验证已通过，[MiniNet job #11](https://gitlab.abworks.cn/abworks-dev/aboard-host/-/jobs/11) 已通过 V002 原生闭环。上述 WSL 演练、MiniNet v2 归档与 `verify-agent`（UID/GID `1007`）属于历史方案。当前交接使用 `ai-worker`（UID `995`、GID `985`），产物、配置、运行约束及原始 ZIP 见 `.data/logs/mininet-wb138/v002-next/producer-handoff.md`，SHA-256 `7f724c9a7c8baae154803c7cf8b7b879021ef390a6fe1e23efc0294f30671302`。Workbench 已按 WB138 独立签收同次输入及 V002 原始证据。计划第 1 步完成。

```
<!-- /specs-archive-body: tasks-stage1-historical-handoff-evidence -->
