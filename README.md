# OpenCode Installation Guide

![Windows](https://img.shields.io/badge/Windows-10%2F11-0078D4?logo=windows&logoColor=white)
![Android](https://img.shields.io/badge/Android-Phone-3DDC84?logo=android&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)

A simple, beginner-friendly guide to setting up **OpenCode** like a normal AI app:

- the **Windows desktop app** on your PC
- the **OpenCode app on your phone** (Android or iPhone)
- your **own API keys** from NVIDIA and Gemini, if you want them

**No command line. No terminal. No second computer.** You download apps, click buttons, and sign in.

---

## Will it work on an older Windows 10 gaming PC?

Yes, if the PC meets these official minimums:

| Requirement | Minimum |
| --- | --- |
| Operating system | **64-bit Windows 10, build 1809 or later** (or Windows 11) |
| Processor | 64-bit x64 |
| RAM | 4 GB minimum (8 GB+ recommended) |
| Free space | About 10 GB |
| Internet | Required for downloads and AI models |

Node.js 26, Java 25, Ghidra 12.2, and REA all support Windows 10 x64. You do **not** need a new graphics card or a high-end CPU.

**Limits to know on Windows:** REA's Ghidra support on Windows is a read-only, experimental boundary. It can inspect native PE `.exe`/`.dll` files, DOS MZ programs, and some raw images, but it cannot save Ghidra annotations or use Hopper-only features. JavaScript/web analysis works fully. Normal chatting via the desktop app is unaffected.

If the PC is 32-bit Windows, or Windows 10 older than build 1809, update Windows first. To check: press Windows key + R, type `winver`, press Enter.

---

## Quick start

### 1. Install the Windows app

1. Open **https://opencode.ai/desktop** in your browser.
2. Click **Download for Windows (x64)**.
3. Open the downloaded file, then click **Next → Install → Finish**.
   - If Windows asks permission, click **Yes**.
4. Open the **OpenCode** app from the Start menu.

Direct download: https://opencode.ai/update/api/latest/desktop/opencode/opencode-desktop-win-x64.exe

### 2. Sign in

In the app, find **Connect a provider**, **Accounts**, or **Settings → Providers**. Choose a provider, sign in with **your own** account, or use the free models.

### 3. Optional: your own API keys

| Provider | Get a free key |
| --- | --- |
| NVIDIA | https://build.nvidia.com/ → sign in → **Get API Key** |
| Google Gemini | https://aistudio.google.com/apikey → sign in → **Create API key** |

Paste the key into the app's provider settings and choose a model. Full steps: [docs/API-KEYS.md](docs/API-KEYS.md).

### 4. Install the phone app

- **Android:** Google Play → **OpenCode** by **Anomaly Innovations, Inc.**
- **iPhone:** install **TestFlight**, then https://testflight.apple.com/join/M9eFEE1q

### 5. Pair the phone to the PC

1. In the PC app: **Settings → Pairing → Show details**.
2. Scan the QR code with the phone app.

The phone is a remote control — the assistant runs on your PC, so keep the PC on. QR codes work once and expire in 5 minutes. Full steps: [docs/MOBILE-SETUP.md](docs/MOBILE-SETUP.md).

### 6. Use it

Type what you want in plain English:

> Explain what this project does and write a README.

Approve or reject the changes it suggests. That's it — like any other AI app.

### If you see an error about `.\install.ps1`

You are following an old instruction. **Ignore it.** You do not need to paste anything into PowerShell to use OpenCode. For the optional extras, download the current ZIP from this page again and **double-click `SETUP-EXTRAS.bat`** in the extracted folder. That's all.

---

## The simple guide

[START-HERE.md](START-HERE.md) is the full beginner guide: every click, every step, nothing assumed.

---

## One-time extras setup (optional)

To add the deeper tools — the memory plugin and REA reverse engineering with Ghidra and Java — just **double-click `SETUP-EXTRAS.bat`** in this folder once, click **Yes** if Windows asks permission, and wait. Everything else is automatic.

**After it finishes: the easiest option is to reboot the PC.** That guarantees everything reloads cleanly. If you would rather not reboot, close OpenCode completely and open it again — the new plugin and tools only load on a fresh start. After that, use the Windows app normally.

It works on Windows 10/11 gaming PCs. It needs about 10 GB of free space and internet. Ghidra's native binary analysis on Windows has some limits; JavaScript/web analysis works fully.

### Advanced documentation

These are **not needed** to use OpenCode like a normal AI app. They are here only if you want the deeper reverse-engineering setup later.

**Important:** these are **documentation pages**, not install buttons. Clicking a link opens a page you can read — it does not install anything. The extras themselves are installed by **double-clicking `SETUP-EXTRAS.bat`** in the folder you downloaded:

| Document | What it covers |
| --- | --- |
| [docs/OLDER-PC.md](docs/OLDER-PC.md) | Older hardware tips, automatic low-spec tuning, minimums. |
| [docs/HOW-TO-USE.md](docs/HOW-TO-USE.md) | Everyday use, prompt examples, troubleshooting. |
| [docs/API-KEYS.md](docs/API-KEYS.md) | Detailed NVIDIA and Gemini key walkthroughs. |
| [docs/MOBILE-SETUP.md](docs/MOBILE-SETUP.md) | Phone app install and pairing details. |
| [LINKS-AND-MANUAL-SETUP.md](LINKS-AND-MANUAL-SETUP.md) | Official links and manual setup for the optional extras. |

---

## Security

Use your own accounts and your own keys. Never share passwords, API keys, or pairing QR codes with anyone. Nothing secret is stored in this repository.

---

## License

[MIT](LICENSE)
