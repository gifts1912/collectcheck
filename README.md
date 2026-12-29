# Assignment Submission Tracker · CollectCheck

Assignment Submission Tracker — Match submitted files to a class roster. Compare rounds and export missing items to Excel. Local processing on your computer.

[中文使用指南](packages/harness/README.zh.md) · [English guide](packages/harness/README.md) · [Zhiyuan Vision tools](https://www.zhiyuanv.com/software.html?lang=en)

## Try it in DeepSeek Harness

Select the roster and submissions folder. Check duplicate IDs and uncertain files, compare the next round, then export to Excel.

[See the walkthrough](https://www.zhiyuanv.com/en/deepseek-harness-collectcheck-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=collectcheck)

选取名单和提交目录，先检查重复学号和无法确定归属的文件。补交后对比两轮记录，再导出 Excel。

[操作教程](https://www.zhiyuanv.com/deepseek-harness-collectcheck-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=collectcheck)

## Install

```bash
dsh plugin --profile web add dsh-collectcheck
```

Use DeepSeek Harness 0.4.0-rc.1. Choose the profile you run, close it before installation, then restart it. Each profile has its own plugin list.

```bash
dsh plugin --profile web add dsh-collectcheck@0.1.2
```

For Desktop, start it once, quit it fully, then install into its desktop profile.

```bash
dsh plugin --profile desktop add dsh-collectcheck@0.1.2
```

If your registry has not picked up the release or your package manager delays new versions, download the [release archive](https://github.com/gifts1912/collectcheck/releases/download/v0.1.2/dsh-collectcheck-0.1.2.tgz). From the folder containing that file, run the following command for the web profile. Replace web with desktop for the desktop application.

```bash
dsh plugin --profile web add ./dsh-collectcheck-0.1.2.tgz
```

![CollectCheck demo](assets/demo-collectcheck-en.gif)

## Features

- Match submitted files to a class roster
- Compare rounds and export missing items to Excel
- Process files locally without uploading source data

## Example

Open a local workspace in Harness. Click Try Demo in the welcome area to explore the sample in the right panel. For your own work, open the plugin from the document preview toolbar. Use paths relative to the open workspace and review any confirmation in the panel before allowing a write.

Opening More tools requests and caches a list from ZhiyuanV as needed. It sends the plugin name, version, language, host, OS and display settings. Workspace paths, files and conversations stay out of this request.

## Uninstall

Close the running profile before removing the package. Use the same profile you chose when installing.

```bash
dsh plugin --profile web remove dsh-collectcheck
```

## 中文安装

作业收交统计 · CollectCheck 适用于 DeepSeek Harness 0.4.0-rc.1。网页端和桌面端的插件分别安装。请先关闭对应的应用，按上方步骤安装，重启后点击「体验示例」。可在工作台右上角打开「更多工具」查看产品目录。

## CollectCheck · 作业收交统计

作业收交统计：按学号核对材料和作业收交情况，对比补交轮次并导出 Excel 缺交表。只生成催交草稿，不发送，本机处理。

打开「更多工具」时，插件会按需向智元视界请求并缓存工具清单。请求包含插件名、版本、语言、宿主、系统和展示配置，不含工作区路径、文件或对话内容。

从 Harness 本机工作区的文档预览工具栏进入，右下角可体验内置示例。文件路径相对当前工作区，输出目录需已存在。确认操作请在本机页面执行。

操作顺序　scan → compare → export

### 核对收件

名单示例 `id,name` 和 `0001,张三`。收件目录填写 `["in"]`，材料规则使用下面的 JSON。

```json
[{"id":"报告","suffixes":["pdf"],"tokens":["报告"]},{"id":"源码","suffixes":["zip"],"tokens":[]}]
```

`0001_张三_报告.pdf` 可以匹配。可选的索引文件保存相对路径与编号的映射，例如 `{"in/原附件.pdf":"0001"}`。姓名、材料冲突时按候选引用复核。选择上一轮引用再扫描即可对比。草稿只列确定缺件。导出先确认目录，工作簿分别列出人数和件数、明细、孤立文件与变化。

## Distribution

The prebuilt Harness plugin is in [packages/harness](packages/harness). See [license terms](packages/harness/LICENSE.md). This independent plugin is published by Zhiyuan Vision.

## Local MCP and CLI

Node.js 24 or newer is required. Inspect the command list before using real files. Run this in a directory you control.

```bash
npx -y collectcheck-mcp@0.1.2 describe
npx -y collectcheck-mcp@0.1.2 serve --open
```

Use `npx -y collectcheck-mcp@0.1.2 mcp` for stdio. To register with one of Cursor, Claude Code or Codex, use `npx -y collectcheck-mcp@0.1.2 install --hosts cursor`, substituting `claude-code` or `codex` as needed. Use `uninstall` with the same host to remove registration. The local panel uses paths relative to the current workspace. Confirm any writes in the panel. The standalone CLI cannot observe live Harness sessions. Skill-only installations have no direct access to your computer.

## 本机使用

在自己的测试工作区中运行，先试用内置示例。需要实时会话的功能只能在支持的 Harness 宿主内使用，独立模式仅处理已提供的本地资料或离线记录。确认写入前请核对范围和目标目录。不要将凭据、私人会话或原始名单粘贴到外部服务。遇到问题时请在 [Issues](https://github.com/gifts1912/collectcheck/issues) 提供版本、复现步骤与脱敏示例。

![CollectCheck 中文示例](assets/demo-collectcheck-zh.gif)

## DeepSeek Harness

[谁没交作业？如何生成缺交名单？](https://www.zhiyuanv.com/deepseek-harness-collectcheck-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=collectcheck) · [教师办公](https://www.zhiyuanv.com/deepseek-harness-teaching-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=collectcheck)

点击「体验示例」，比较应交、已交与缺交的数值。 应交 2 件、已交 1 件、缺交 1 件。每人交多份材料时，缺件数量可能多于缺交人数。

[Who still has missing assignments?](https://www.zhiyuanv.com/en/deepseek-harness-collectcheck-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=collectcheck) · [Teacher workflows](https://www.zhiyuanv.com/en/deepseek-harness-teaching-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=collectcheck)

Run the sample and compare expected, received and missing counts. Two items were expected, one arrived and one is missing. A student may owe several files.

[More local tools by Zhiyuan Vision](https://www.zhiyuanv.com/software.html?utm_source=github_crosspromo)
