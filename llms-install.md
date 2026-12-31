# Assignment Submission Tracker · CollectCheck

Assignment Submission Tracker — Match submitted files to a class roster. Compare rounds and export missing items to Excel. Local processing on your computer.

[中文使用指南](packages/harness/README.zh.md) · [English guide](packages/harness/README.md) · [Zhiyuan Vision tools](https://www.zhiyuanv.com/software.html?lang=en)

## Install

```bash
dsh plugin --profile web add dsh-collectcheck
```

Use DeepSeek Harness 0.4.0-rc.1 or 0.4.0-rc.2. Choose the profile you run, close it before installation, then restart it. Each profile has its own plugin list.

```bash
dsh plugin --profile web add dsh-collectcheck@0.1.8
```

For Desktop, start it once, quit it fully, then install into its desktop profile.

```bash
dsh plugin --profile desktop add dsh-collectcheck@0.1.8
```

If your registry has not picked up the release or your package manager delays new versions, download the [release archive](https://github.com/gifts1912/collectcheck/releases/download/v0.1.8/dsh-collectcheck-0.1.8.tgz). From the folder containing that file, run the following command for the web profile. Replace web with desktop for the desktop application.

```bash
dsh plugin --profile web add ./dsh-collectcheck-0.1.8.tgz
```

![CollectCheck demo](assets/demo-collectcheck-en.gif)




Node.js 24 or newer is required. Inspect the command list before using real files. Run this in a directory you control.

```bash
npx -y collectcheck-mcp@0.1.8 describe
npx -y collectcheck-mcp@0.1.8 serve --open
```

Use `npx -y collectcheck-mcp@0.1.8 mcp` for stdio. To register with one of Cursor, Claude Code or Codex, use `npx -y collectcheck-mcp@0.1.8 install --hosts cursor`, substituting `claude-code` or `codex` as needed. Use `uninstall` with the same host to remove registration. The local panel uses paths relative to the current workspace. Confirm any writes in the panel. The standalone CLI cannot observe live Harness sessions. Skill-only installations have no direct access to your computer.
