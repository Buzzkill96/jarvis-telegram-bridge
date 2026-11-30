# JARVIS Telegram Bridge

Chat with your own AI agent from your phone using Telegram, while the agent does the real work on your laptop.

I built **JARVIS**, an autonomous job-hunt agent, in [Claude Code](https://code.claude.com). This project connects it to Telegram, so I can send it a message from anywhere ("skip Naukri today", "how many jobs did you apply to this week?") and get the answer back in the same chat.

> **I'm not a software engineer.** I come from a non-coding background and set this up step by step with help from Claude. If I can do it, you can too. The guides here are written in plain language for beginners.

---

## How it works

```
You (Telegram on your phone)
        │
        ▼
  Your Telegram bot
        │
        ▼
Claude Code on your laptop  ──►  does the work in your agent's folder
        │
        ▼
  Reply comes back to you in Telegram
```

It uses Claude Code's official **Channels** feature with Anthropic's official Telegram plugin. No custom server, no hosting costs.

---

## What you need

- A **Windows** laptop
- A **Claude Pro or Max** subscription (Claude Code uses it to log in)
- **Telegram** on your phone
- About **30 minutes**

---

## What's in this repo

| File | What it's for |
|---|---|
| [`docs/SETUP.md`](docs/SETUP.md) | Full step-by-step setup guide for beginners |
| [`docs/TROUBLESHOOTING.md`](docs/TROUBLESHOOTING.md) | Fixes for every problem I ran into |
| [`Start-JARVIS-Telegram.bat`](Start-JARVIS-Telegram.bat) | One-click start button for your agent with Telegram switched on |
| `.gitignore` | Stops secret files (like your bot token) from being uploaded |

---

## Quick start

1. Follow [`docs/SETUP.md`](docs/SETUP.md) from top to bottom.
2. Open `Start-JARVIS-Telegram.bat` in Notepad and change the folder path to your agent's folder.
3. Double-click it, then message your bot on Telegram.

---

## Things to know

- **Your laptop must be on** and the start window must stay open (minimise it, don't close it). Closing it switches Telegram off.
- **Channels is a research preview feature** in Claude Code, so commands may change over time.
- **Every message uses your Claude usage limit.** Short, specific messages are cheapest.
- **Only you can talk to your agent.** The setup locks the bot to your Telegram account.

---

## Security

- **Never** share or upload your Telegram bot token. It works like a password.
- The token is saved on your laptop at `C:\Users\<you>\.claude\channels\telegram\.env`, outside this repo.
- If your token ever leaks, open **@BotFather** in Telegram, send `/revoke`, and save the new token with `/telegram:configure <new token>`.

---

## Credits

- [Claude Code Channels documentation](https://code.claude.com/docs/en/channels)
- [Official Telegram plugin source](https://github.com/anthropics/claude-plugins-official/tree/main/external_plugins/telegram)

## License

[MIT](LICENSE)
