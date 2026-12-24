<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/mcpportal/.github/main/media/banner-dark.png">
  <img src="https://raw.githubusercontent.com/mcpportal/.github/main/media/banner-light.png" width="100%" alt="Switch agents. Not context.">
</picture>

# MCP Portal for Homebrew

Install the MCP Portal command line client on macOS or Linux. Node.js is not needed.

```sh
brew install mcpportal/tap/mcpportal
```

Then connect an agent. Choose it from the list, sign in and pick a workspace.

```sh
mcpportal connect
```

| | |
| :--- | :--- |
| Update | `brew upgrade mcpportal` |
| Remove | `mcpportal logout --profile codex`, then `brew uninstall mcpportal` |

Sign out of every connected profile before you uninstall. Agents start the installed program, so they lose access to Portal without it.

**Already installed with npm?** Both copies use the same command name. Run `npm uninstall -g @mcpportal/cli` first, then `mcpportal connect` again for each agent.

Archives for each version are in [Releases](https://github.com/mcpportal/homebrew-tap/releases). Homebrew checks their SHA-256 before installing.

MCP Portal CLI is commercial software. You may install and use it, but not copy, redistribute or modify it. The terms are in `LICENSE.txt` inside each archive. This repository contains no source code.
