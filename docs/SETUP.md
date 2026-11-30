# Setup Guide (Windows, beginner-friendly)

Do the parts **in order**. Each part takes a few minutes.

> **Two "rooms" in PowerShell. Read this first, it saves a lot of confusion.**
> - **PowerShell room:** the line starts with `PS C:\...>`. Normal commands like `claude` or `bun --version` go here.
> - **Claude room:** you enter it by typing `claude`. You'll see a box with `>`. Commands that start with **`/`** (like `/plugin`) only work in here.
>
> Also: do all of this in **PowerShell on your laptop**, **not** inside the Claude app or a Claude chat. Those run in the cloud, and the setup won't stay.

---

## Part 1: Create your Telegram bot

1. Install **Telegram** on your phone and sign up.
2. In the search bar, type **BotFather**. Tap the one with the **blue tick**.
3. Tap **Start**, then send `/newbot`.
4. Send a **name** for your bot, for example `JARVIS`.
5. Send a **username**. It must be unique and end in `bot`, for example `myname_jarvis_bot`.
6. BotFather replies with a **token**, a long code like `1234567890:AAH...`. Copy it somewhere safe.

⚠️ The token is like a password. Never share it or upload it.

---

## Part 2: Install Bun (a helper program the Telegram plugin needs)

1. Click **Start**, type **PowerShell**, and open **Windows PowerShell**.
2. Paste this (right-click pastes) and press **Enter**:
   ```
   powershell -c "irm bun.sh/install.ps1 | iex"
   ```
3. **Close PowerShell and open it again.**
4. Check that it worked:
   ```
   bun --version
   ```
   ✅ A number means it worked. ❌ "Not recognized" means you should restart the laptop and try again.

---

## Part 3: Install Claude Code

1. In PowerShell, check whether it's already installed:
   ```
   claude --version
   ```
   ✅ If you see a number, skip to Part 4.
2. If it says "not recognized", install it:
   ```
   irm https://claude.ai/install.ps1 | iex
   ```
3. Close and reopen PowerShell, then run `claude --version` again.
4. **Still "not recognized"?** Windows doesn't know where Claude is. Check that it was installed:
   ```
   Test-Path "$env:USERPROFILE\.local\bin\claude.exe"
   ```
   If it says **True**, run this, then close and reopen PowerShell:
   ```
   [Environment]::SetEnvironmentVariable("Path", $env:Path + ";$env:USERPROFILE\.local\bin", "User")
   ```

---

## Part 4: Open PowerShell in your agent's folder and log in

1. Open **File Explorer** and go to your agent's folder (mine is `job-agent`).
2. Click the **address bar** at the top, type `powershell` and press **Enter**. PowerShell opens inside that folder.
3. Type `claude` and press **Enter**.
4. Choose **"Claude account with subscription"** and press **Enter**. Your browser opens, so sign in and click **Authorize**.
5. If it asks whether you trust this folder, choose **Yes**.

✅ You're in the Claude room when you see a box with `>`.

---

## Part 5: Install the Telegram plugin

In the Claude room box, type:
```
/plugin install telegram@claude-plugins-official
```
- If it asks about **scope**, choose **user**.
- If it says **"Marketplace not found"**, run this, then try again:
  ```
  /plugin marketplace add anthropics/claude-plugins-official
  ```
- If it says **"Run /reload-plugins"**, type `/reload-plugins`.

✅ You should see: **"Installed telegram. Plugin is now active."**

---

## Part 6: Save your bot token

```
/telegram:configure PASTE-YOUR-TOKEN-HERE
```
✅ It should say the token was saved to `~/.claude/channels/telegram/.env`, which is on your laptop.

---

## Part 7: Restart with Telegram switched on

1. Type `/exit` to leave the Claude room.
2. At the `PS C:\...>` line, run:
   ```
   claude --channels plugin:telegram@claude-plugins-official
   ```
3. ✅ You should see: **"Channels (experimental) messages from plugin:telegram... inject directly in this session"**
4. If it asks to "try the new fullscreen renderer", either answer is fine.

---

## Part 8: Link your phone and lock it to you

1. On your phone, open your bot in Telegram and send **"hi"**.
2. The bot replies with a **pairing code**.
3. In the Claude room box, type:
   ```
   /telegram:access pair THE-CODE
   ```
4. Lock it so **only you** can message your agent:
   ```
   /telegram:access policy allowlist
   ```
5. **Test it:** send *"What's in my folder?"* from Telegram. The reply arrives in Telegram, while the PowerShell window only shows "sent".

No reply? See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

---

## Part 9: Set up the one-click start button

1. Open `Start-JARVIS-Telegram.bat` from this repo in **Notepad**.
2. Change this line to your own agent's folder path:
   ```
   set "JARVIS_FOLDER=C:\Users\YourName\job-agent"
   ```
   (To find the path: open the folder in File Explorer, click the address bar, and copy it.)
3. Save it, then copy the file to your **Desktop**.
4. From now on, **double-click it** to start your agent with Telegram on.

---

## Part 10: Keep your laptop awake

1. Go to **Settings → System → Power & battery → Screen and sleep**.
2. Set **"When plugged in, put my device to sleep after"** to **Never**.

---

## Daily routine

1. Plug in the laptop.
2. Double-click **Start-JARVIS-Telegram.bat**.
3. **Minimise** the window (the **–** button). Don't close it.
4. Message your agent from Telegram whenever you like.

You only pair once. After that, it remembers you.
