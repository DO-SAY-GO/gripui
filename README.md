# gripui

**Pair browsing for you and your AI agent.** One real browser, two drivers: your agent does the clicking, you take the wheel whenever you want and hand it back when you're done.

gripui is a local CLI that drives your own Chrome or Firefox over CDP and WebDriver BiDi. Instead of screenshots or brittle selectors, your agent gets the page as structured state with numbered actions it can act on directly.

**Installed gripui and need a key?** Browser actions need a paid license: Solo Dev is $129/year (2 machines, 2-day refund) and Pro Runner is $499/year. [**Get a Grip license**](https://gripui.com/go/gh-gripui-readme-key?to=pricing)

[![gripui CLI running select, hud, and click to filter dependent dropdowns in Chrome on quotes.toscrape.com](readme-files/quotes-dropdown-demo.webp)](https://gripui.com/go/gh-gripui-readme-demo?to=handoff)

`gripui select`, `gripui hud`, and `gripui click` driving dependent dropdowns in Chrome on `quotes.toscrape.com` after a page reload.


This repository hosts public releases and the issue tracker. Site and docs: **[gripui.com](https://gripui.com)**.

## Install

Homebrew (macOS or Linux x86-64):

```sh
brew tap do-say-go/tap
brew trust --formula do-say-go/tap/gripui
brew install do-say-go/tap/gripui
```

macOS / Linux installer:

```sh
curl -fsSL https://gripui.com/install.sh | bash
```

Windows (PowerShell):

```powershell
irm https://gripui.com/install.ps1 | iex
```

Other routes:

- Nix (macOS arm64/x64, Linux x86-64; unfree binary): `NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:DO-SAY-GO/gripui -- --version` ([pricing](https://gripui.com/go/pkg-nix-grip?to=pricing))
- Scoop (Windows): `scoop bucket add dosaygo https://github.com/DO-SAY-GO/scoop-bucket` then `scoop install gripui`
- Claude Code plugin marketplace: `/plugin marketplace add DO-SAY-GO/grip-plugin` then `/plugin install grip@dosaygo-grip` (the plugin does not install the binary); also listed in [awesome-ai-plugins](https://github.com/hashgraph-online/awesome-ai-plugins#readme)

Requires Chrome or Firefox installed locally. Binaries for macOS (arm64, x64), Linux (x64), and Windows (x64) are on the [Releases](https://github.com/DO-SAY-GO/gripui/releases) page with `SHA256SUMS.txt`; the installers verify checksums.

For MCP clients, find `com.gripui/grip` in the [Official MCP Registry](https://registry.modelcontextprotocol.io/v0.1/servers?search=com.gripui%2Fgrip) and install the `.mcpb` asset from [Releases](https://github.com/DO-SAY-GO/gripui/releases).

Claude Code plugin (after installing `gripui` above; the plugin is free, Grip itself needs a paid key):

```
/plugin marketplace add DO-SAY-GO/grip-plugin
/plugin install grip@dosaygo-grip
```

Details and pricing: https://gripui.com/go/pkg-claude-grip?to=pricing

gripui MCP and handoff: [gripui MCP: a real browser for Claude Code and Codex](https://gripui.com/learn/mcp-real-browser), and [human handoff for agent login, 2FA, and CAPTCHA](https://gripui.com/handoff).

## Guides

Task guides at [gripui.com/learn](https://gripui.com/learn):

- [Hand an agent's login, 2FA, or CAPTCHA to a human mid-run, then continue](https://gripui.com/learn/human-login-captcha-handoff)
- [Let an AI coding agent drive your logged-in browser from the terminal](https://gripui.com/learn/agent-logged-in-browser)
- [Give Claude Code or Codex a real browser through MCP](https://gripui.com/learn/mcp-real-browser)
- [Browser automation without writing Playwright scripts](https://gripui.com/learn/browser-automation-without-playwright)
- [Isolate an agent in a dedicated browser profile and sign in for it](https://gripui.com/learn/human-handoff)
- [Take screenshots of pages behind your login from the command line](https://gripui.com/learn/screenshots-behind-login)
- [Download files from a site that needs a login, from a script or agent](https://gripui.com/learn/authenticated-downloads)
- [Fill and submit a web form from a script with verification](https://gripui.com/learn/verified-web-form)
- [Find form fields, enter values, and verify what the site saved](https://gripui.com/learn/forms)
- [Give a browser agent a phone-sized viewport](https://gripui.com/learn/phone-viewport)
- [Run the same browser task in Chrome (CDP) and Firefox (WebDriver BiDi)](https://gripui.com/learn/two-browser-setups)
- [Run your first agent browser session with the look-act-look loop](https://gripui.com/learn/first-session)
- [When a site blocks a headless browser: use a real signed-in browser and hand checks to a person](https://gripui.com/learn/site-blocks-headless-browser)
- [Log in once and fork a persistent browser profile per agent or git worktree](https://gripui.com/learn/agent-profiles-login-once)

## Remote browser on your server

For a remote, isolated browser for your agent on your own server, evaluate [BrowserBox](https://browserbox.io/go/grip-readme-20261204?to=evaluate). Connect using `gripui connect browserbox '<login-link>' --engine`.

Guide: [Run browser agents on your own server: Grip locally, BrowserBox for isolated remote seats](https://browserbox.io/guides/run-browser-agents-own-server).

## The loop

```sh
gripui go https://example.com   # navigate
gripui hud                      # numbered actions on the page
gripui do 3                     # act on one
gripui hud                      # look again
```

Refs reset when the page changes, so every action is followed by a fresh `hud`. When a site needs a person (a login, passkey, or MFA prompt), `gripui human-drives` hands you the browser and `gripui agent-drives` hands it back.

## With coding agents

For copy-paste setup and browser handoff examples, see [Grip agent recipes](https://github.com/DO-SAY-GO/grip-agent-recipes).

```sh
gripui teach
```

This installs a `SKILL.md` into the skill directories of Claude Code, Codex, Gemini CLI, Copilot, and Grok. After that, just ask your agent to do things on the web.

## License

Browser actions need a paid license: Solo Dev ($129/year, up to 2 of your own machines) or Pro Runner ($499/year, up to 3 machines or CI runners), refundable within two days of activation. See [pricing](https://gripui.com/go/gh-grip-readme?to=pricing).

```sh
gripui license activate <key>
gripui license status
```

For local browsing, gripui runs locally. It contacts DOSAYGO only for license activation and validation, billing, support, and abuse prevention; browser contents, URLs, cookies, credentials, screenshots, transcripts, and prompts stay on your machine. Transcripts are redacted by default.

Platform licensing, redistribution, and enterprise terms: [gripui.com/enterprise](https://gripui.com/enterprise).

## Issues

Report bugs [here](https://github.com/DO-SAY-GO/gripui/issues), or run `gripui report-issue` from the session where it happened.
