# Troubleshooting

Real problems I hit while setting this up, and how I fixed them.

---

### `'claude' is not recognized`
Claude Code isn't installed, or Windows can't find it.
- Install it: `irm https://claude.ai/install.ps1 | iex`, then close and reopen PowerShell.
- Still not found? Check with `Test-Path "$env:USERPROFILE\.local\bin\claude.exe"`. If it says **True**, run:
  ```
  [Environment]::SetEnvironmentVariable("Path", $env:Path + ";$env:USERPROFILE\.local\bin", "User")
  ```
  Then close and reopen PowerShell.

---

### `'/plugin' is not recognized`
You typed it in the **PowerShell room**, not the **Claude room**. Type `claude` first, wait for the box with `>`, then type the `/plugin` command there.

---

### Typing `/plugin install ...` opened a Settings page with a list of plugins
You typed it into the **Claude app**, not Claude Code in PowerShell. Close Settings and do it in PowerShell instead (see SETUP.md, Part 4).

---

### The token was saved to `/root/...` or it mentions a "cloud container"
You ran the command in a **cloud** Claude session, not on your laptop. That copy disappears and can't reach Telegram. Redo Parts 4 to 6 in PowerShell on your laptop. The token should be saved under `~/.claude/...` (your `C:\Users\<you>` folder).

Because the token was shown in that chat, get a new one in BotFather with `/revoke`.

---

### The bot doesn't reply at all
1. In the Claude room, type `/mcp`. Find **plugin:telegram:telegram**.
   - Green **✓** means it's connected, so check that you're messaging the right bot.
   - Red **✗** means it failed. Keep going below.
2. Select it with the arrow keys, press **Enter**, then choose **Reconnect**.
   - If it says **"recent failure cached"**, it's remembering an old failure. Reconnect usually fixes it. This is what worked for me.
3. Still failing? Check Bun: `/exit`, then `bun --version`. If it's not recognized, install Bun (SETUP.md, Part 2) and restart.
4. Ask Claude to read the error log for you:
   ```
   Read the newest log in ~\AppData\Local\claude-cli-nodejs\Cache and tell me in simple words why the Telegram plugin failed.
   ```
5. On an **office laptop or office Wi-Fi**? Company networks often block Telegram. Try your phone's hotspot.

---

### It worked before but stopped replying
- Is the laptop **awake**? Is the start window still **open**?
- Did you **revoke the token**? Then save the new one (`/telegram:configure NEW-TOKEN`) and restart.
- Your agent might be waiting for a permission. Check the PowerShell window.

---

### I changed the token but it still uses the old one
The plugin only reads the token when it starts. Type `/exit` and start again with the `.bat` file.
