# DPLAN 实施计划

- 状态：`DRAFT`
- 计划版本：`<version>`
- 创建时间：`<YYYY-MM-DD HH:MM:SS timezone>`
- 源项目：`<absolute-path>`
- 目标项目：`<absolute-path>`
- 审批：`PENDING`

## 1. 目标与范围

### 目标

`<明确、可验证的目标>`

### 非目标

- `<本次不处理的内容>`

### 必须保持不变的约束

- 源项目只读，不得修改。
- 所有 Git 操作仅限本机。
- 不创建 GitHub fork，不修改 remote，不 fetch/pull/push。
- 项目公开或私有状态未知，除非另有明确证据。
- 实验名称与数量完全由项目自身定义。

## 2. 源项目快照

| 项目 | 值 |
| --- | --- |
| 源路径 | `<path>` |
| 分支 | `<branch>` |
| HEAD | `<sha>` |
| origin | `<url-or-none>` |
| upstream | `<url-or-none>` |
| 可见性 | `unknown` |
| GitHub fork 状态 | `unknown` |
| 未提交修改 | `<summary>` |
| 未跟踪文件 | `<count-and-summary>` |
| submodule | `<summary>` |

## 3. 目标工作副本

- 目标目录：`<path>`
- 命名依据：`<slug + timestamp>`
- 目标目录当前状态：仅包含 `plans/`
- 下级 agent 的复制范围：完整工作树、`.git`、未提交修改、未跟踪文件
- 源项目自带 `plans/` 的处理方式：`<non-conflicting destination>`
- 本地分支名：`<branch>`
- Git 策略：`record-only` 或 `local-commits`

## 4. 实施工作包

按依赖顺序列出。每个工作包必须给出涉及文件、行为变化和验证方式。

### WP-1 `<name>`

- 目的：
- 涉及文件/模块：
- 实施内容：
- 完成证据：

### WP-2 `<name>`

- 目的：
- 涉及文件/模块：
- 实施内容：
- 完成证据：

## 5. 静态检查与严格冒烟测试

### 静态检查

```text
<command>
```

预期：

```text
<exit code, output, or invariant>
```

### 严格冒烟测试

冒烟测试必须经过真实入口，并使用最小但真实的输入；不得只验证 import。

```text
<command>
```

- 工作目录：
- 输入：
- 预期输出：
- 必须验证的字段/格式：
- 退出码要求：
- 失败后的停止条件：

## 6. 实验发现

- 结论：`none` 或 `<finite manifest>`
- 权威定义来源：`<path and key/line>`
- 发现数量：`<count>`
- 若为 none：不运行任何实验，完成代码和冒烟验证后直接进入报告。
- 若存在歧义：停止执行并询问用户，不得自行补全。

## 7. 实验执行清单

仅当项目明确声明实验时填写。`S2` 只是可能出现的项目标签，不是固定术语。

| ID | 定义来源 | 配置 | 工作目录 | 启动命令 | 输出目录 | 指标 | 验收标准 | tmux 窗口 | 日志 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `<id>` | `<path/key>` | `<config>` | `<cwd>` | `<command>` | `<output>` | `<metric>` | `<condition>` | `<window>` | `<log>` |

机器可读版本：`plans/experiment-manifest.yaml`

## 8. 风险与待决定事项

- `<risk or decision>`

## 9. 验收标准

- [ ] 源项目未被修改，并有前后证据。
- [ ] 目标副本包含完整 `.git`、未提交修改和未跟踪文件。
- [ ] DPLAN 计划未被覆盖，源项目自带计划被保留。
- [ ] Git 操作全部在本机，未发生任何远端变更。
- [ ] 实施范围与审批计划一致。
- [ ] 静态检查通过。
- [ ] 严格冒烟测试通过。
- [ ] 仅运行了项目定义的实验；数量、名称和命令一致。
- [ ] 每个实验都有日志、输出、指标和验收证据。
- [ ] 报告区分已证实、失败和未验证内容。

## 10. 报告要求

下级 agent 必须生成 `plans/verification-report.md`，列明实际命令、退出码、
产物路径、指标、失败与重试、未完成事项。根 agent 必须独立核验，不能只复述
下级 agent 的结论。

## 11. 审批

本计划必须由用户明确批准后才能执行。任何实质性修改都会使现有审批失效。
