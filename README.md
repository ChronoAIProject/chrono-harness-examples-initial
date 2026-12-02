# chrono-harness 首次接入示例

这是没有业务项目的文档宿主，用于验证明确的首次文件清单与后续普通变更。所有跟踪文件均登记到 `.chrono-harness/FILEMAP.json`。安装器变更按登记选择专属检查。

## 安装和检查

官方工具由 Copier 9.19.1 从 [chrono-harness-copier 的固定提交](https://github.com/chrono-harness/chrono-harness-copier/tree/6966bbf6ccb123c352cebab6dca13d61f0611b9b) 渲染。完整 21 项选择见 [模板答案](.chrono-harness/template-answers.yml)，逐工具版本和平台摘要见 [mise 配方](.config/mise/conf.d/chrono-harness.toml)。

在新的检出中安装 mise，再从仓库根执行：

```sh
mise trust
mise run harness-setup
mise run harness-check
```

`harness-setup` 先调用生成的 `.chrono-harness/install.sh --host-root .`，按原发行锁把本仓检查入口所用的程序安装到 `.chrono-harness/bin/`。该锁继续固定 [v0.1.5-dev.44628055357.1.g342afa795c39b8273588ecf07f1acb89e843ae0d](https://github.com/ChronoAIProject/chrono-harness/releases/tag/v0.1.5-dev.44628055357.1.g342afa795c39b8273588ecf07f1acb89e843ae0d)。然后 Copier 安装器解析并校验全部选定工具，供 mise 环境与安装验证使用。`harness-check` 转发至本仓原有的 `.chrono-harness/bin/chrono-harness check`。CI 保持 macOS arm64／`macos-26`，从登记的 bootstrap 钉住 mise 后执行同一安装任务。

候选须已提交且检出干净。schema 4 的 `canonical_check` 明确选择本地工作树输入程序和 CI 事件输入程序，二者使用相同短命令。PR 检查固定合并提交，以第一父为基线并核第二父是事件 head；dev push 使用实际 before／after。Git 由本轮观察并绑定，不声称本地与 CI 的环境完全相同。

有父提交的普通文档 DELTA 核对文件清单与声明输入。修改安装链时，同一检查还执行工作流校验、Verus 整根验证和安装配方的 Rust 行为断言。Verus 根为 `.chrono-harness/ci/host_adapters.rs`，编译输入包括实际安装入口、mise 选择和部署工作流。初始清单仅适用于已确认无父的事件；不能用初始模式跳过普通 DELTA。历史首次公开根为 `4ee7954241eb3c4a40e6cff2c8d2d67beb390a9a`，它及其旧安装锁只是历史事实，不能作为本轮采用成功的证据。

## 指南和 CI

编辑 `.chrono-harness/instructions/` 中的采用源后运行：

```sh
.chrono-harness/bin/chrono-instructions generate --host-root .
```

保留现有英语指南选择；`AGENTS.md` 是目标字面值为 `CLAUDE.md` 的相对符号链接，不手改生成块，也不因安装新二进制覆盖宿主定制。

CI 来源为 `.chrono-harness/ci/github.json`，采用 `chrono-github-ci/v4`；普通检查使用绑定 Git 的 `chrono-ci-check/v2`，保留独立的 `chrono-initial-check/v1` 初始合同：

```sh
.chrono-harness/bin/chrono-ci generate --host-root . --config .chrono-harness/ci/github.json
.chrono-harness/bin/chrono-ci verify --host-root . --config .chrono-harness/ci/github.json
```

规则、CI 或稳定性迁移先经过 feature → integration 的真实 PR，再进入 dev；本仓未启用原生自动合并，现有 GitHub App 无权修改该设置；AI 等适用 CI 全部通过后，用现有合并入口匹配当前 head，按原有保护交付，不申请额外权限或增加确认关卡。CI 成功、PR 合并、dev 落地和新版实际采用分别核对。

## 工作树和恢复

`.chrono-harness/worktree.json` 明确登记 remote、Git、原报告、本地输入和两种分支角色；通过已安装的 `chrono-worktree start` 从最新 dev 创建 feature 或 integration。源码与获取端的已提交政策须符合当前工作树合同；不手造 origin 回执。

中断或部分效果按原 intent、报告、HEAD／index 和实际物理身份恢复，不从目录名、年龄、静默或缺失 PID 推断完成，也不删除未保全源码与提交。维护计划放在登记的 `.chrono-harness/state/` 中，继续使用固定发布的[工作树合同](https://github.com/ChronoAIProject/chrono-harness/blob/v0.1.5-dev.44628055357.1.g342afa795c39b8273588ecf07f1acb89e843ae0d/docs/worktree.md)。

## 验收边界

安装工具不启用完整治理，也不证明完整外部输入、跨平台同判或全部 SPEC。当前共享治理登记仍为 proposed。此次升级的实际范围以本仓 PR、dev 落地运行与安装原回执为准，不能凭本文宣称迁移完成。升级和失败恢复沿用本轮固定发布的[安装与升级合同](https://github.com/ChronoAIProject/chrono-harness/blob/v0.1.5-dev.44628055357.1.g342afa795c39b8273588ecf07f1acb89e843ae0d/docs/distribution.md)。
