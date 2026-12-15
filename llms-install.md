# Grip (`gripui`) MCP Setup for Cline

Grip (`gripui`) is a local CLI and stdio MCP server (`gripui mcp`) that drives your own Chrome or Firefox over CDP and WebDriver BiDi. An agent sees structured page state with numbered actions, and a human can take over (`gripui human-drives`) and hand control back (`gripui agent-drives`) on the same tab.

## Requirements and License

- Chrome or Firefox installed locally.
- Browser actions require a paid Grip license: Solo Dev ($129/year, up to 2 of your own machines) or Pro Runner ($499/year, up to 3 machines or CI runners), refundable within 2 days of activation.
- Pricing: https://gripui.com/go/pkg-cline-grip?to=pricing
- Terms: https://gripui.com/terms

`gripui --version`, `gripui license status`, and the `gripui mcp` stdio handshake work before activation; browser actions fail closed until a license key is active.

## 1. Install the `gripui` Binary

Install with one of the commands below for the current OS:

macOS / Linux (Homebrew):

```sh
brew tap do-say-go/tap
brew trust --formula do-say-go/tap/gripui
brew install do-say-go/tap/gripui
```

macOS / Linux (installer script, verifies `SHA256SUMS.txt`):

```sh
curl -fsSL https://gripui.com/install.sh | bash
```

Windows (Scoop):

```powershell
scoop bucket add dosaygo https://github.com/DO-SAY-GO/scoop-bucket
scoop install gripui
```

Windows (PowerShell installer, verifies `SHA256SUMS.txt`):

```powershell
irm https://gripui.com/install.ps1 | iex
```

npm (check registry availability first with `npm view gripui version`; if not yet published to npmjs.org, use one of the platform installers above):

```sh
npm install -g gripui
```

Verify that the binary is on `PATH`:

```sh
gripui --version
```

## 2. Configure Cline MCP Settings

Add the `grip` server to `cline_mcp_settings.json`:

```json
{
  "mcpServers": {
    "grip": {
      "command": "gripui",
      "args": ["mcp"],
      "disabled": false,
      "autoApprove": []
    }
  }
}
```

If Cline runs inside a GUI editor whose `PATH` does not include the install directory, resolve the binary path with `which gripui` (macOS/Linux) or `where.exe gripui` (Windows) and set `"command"` to that full path.

## 3. Check and Activate the License

Check current license state:

```sh
gripui license status
```

If no active license is shown, ask the user for their Grip license key (or direct them to https://gripui.com/go/pkg-cline-grip?to=pricing), then activate and confirm:

```sh
gripui license activate <key>
gripui license status
```

## 4. Verify and Notes

- Confirm `gripui mcp --help` exits `0` and Cline shows the `grip` MCP server connected.
- Local privacy boundary: browser contents, URLs, cookies, credentials, screenshots, transcripts, and prompts stay on the user's machine. Grip contacts DOSAYGO only for license activation and validation, billing, support, and abuse prevention.
