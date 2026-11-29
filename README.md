# OpenCode Installation Guide

![Windows](https://img.shields.io/badge/Windows-10%2F11-0078D4?logo=windows&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)
![OpenCode](https://img.shields.io/badge/OpenCode-v2-181717?logo=github&logoColor=white)

A beginner-friendly, complete installation guide for **OpenCode** on Windows — with a long-term memory plugin, **REA** reverse-engineering tools, Ghidra, and Java. It also walks you through getting your **own free API keys** from NVIDIA and Google Gemini.

**No second computer is needed.** There is no host PC to rent, nothing in the cloud, and nothing that has to stay switched on for anyone else. Everything runs on your own Windows machine.

---

## Contents

- [What you get](#what-you-get)
- [Requirements](#requirements)
- [Quick start](#quick-start)
- [Manual installation](#manual-installation)
- [Get your own API keys (free)](#get-your-own-api-keys-free)
  - [NVIDIA NIM](#nvidia-nim)
  - [Google Gemini](#google-gemini)
- [How to use it all](#how-to-use-it-all)
- [Use REA](#use-rea)
- [Use it from your phone (iOS and Android)](#use-it-from-your-phone-ios-and-android)
- [Keep it updated](#keep-it-updated)
- [Troubleshooting](#troubleshooting)
- [Security](#security)
- [License](#license)

Full documents:

| Document | What it covers |
| --- | --- |
| [START-HERE.md](START-HERE.md) | The complete beginner guide, every step explained. |
| [LINKS-AND-MANUAL-SETUP.md](LINKS-AND-MANUAL-SETUP.md) | Official download links and click-by-click instructions for each tool. |
| [docs/HOW-TO-USE.md](docs/HOW-TO-USE.md) | **How to use everything day to day** — commands, memory, REA workflows, providers, phone, troubleshooting. |
| [docs/API-KEYS.md](docs/API-KEYS.md) | Detailed API-key walkthroughs for NVIDIA and Gemini. |
| [docs/MOBILE-SETUP.md](docs/MOBILE-SETUP.md) | iPhone/Android app installation and pairing with your PC. |
| [SHARE-THIS.txt](SHARE-THIS.txt) | Short plain-text version of the steps. |

---

## What you get

| Component | What it does |
| --- | --- |
| **Node.js** | The engine the installers need. |
| **OpenCode** | The AI assistant that lives in your terminal. |
| **opencode-mem** | A memory plugin — the assistant remembers between sessions. |
| **Java 25** | The runtime Ghidra needs. |
| **Ghidra 12.2** | Free tool that takes compiled programs apart. |
| **REA** | Reverse-engineering tools for the assistant, plus a skill that teaches it how to use them. |

---

## Requirements

- Windows 10 or 11
- Internet connection
- About 10 GB of free disk space
- 30–60 minutes (mostly downloads)
- Your own free account with a model provider — or use OpenCode's free models to start

---

## Quick start

Clone or download this repository, then open a PowerShell window in the repository folder and run:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

The installer performs these steps in order:

1. Checks the environment
2. Installs Node.js (LTS)
3. Installs OpenCode (`npm install -g @opencode/cli`)
4. Adds the memory plugin (`opencode plugin add opencode-mem`)
5. Installs Java 25
6. Downloads and extracts Ghidra 12.2 into `C:\Tools`
7. Registers REA with OpenCode and installs its skill
8. Runs a final check

When it finishes, open a **new** PowerShell window and check the installation:

```powershell
powershell -ExecutionPolicy Bypass -File .\verify.ps1
```

Every line should say `PASS`.

---

## Manual installation

If you want to understand or perform each step yourself, follow:

1. [START-HERE.md](START-HERE.md) — the complete guide, in order, with every command explained.
2. [LINKS-AND-MANUAL-SETUP.md](LINKS-AND-MANUAL-SETUP.md) — every official download link and what to click.

Everything is installed from official public sources. No personal configuration from any other machine is copied.

---

## Get your own API keys (free)

> **Never share your API keys, paste them into chat, or commit them to Git.** Treat them like passwords. They are stored locally by OpenCode — see [Security](#security).

Both providers below are already in OpenCode's model catalog, so no extra provider configuration is needed.

### NVIDIA NIM

NVIDIA offers free hosted model endpoints for prototyping (rate-limited; no credit card required in the documented sign-up flow).

1. Open **https://build.nvidia.com/** in your browser.
2. Click **Sign In**. If you do not have an NVIDIA account, enter your email and create one. Signing in enrols you in the free NVIDIA Developer Program.
3. Do one of the following:
   - On any model page, click **Get API Key**; or
   - Open **Settings → API Keys** and click **Generate API Key**.
4. Copy the key. It usually starts with `nvapi-`. Store it somewhere safe.
5. Connect it to OpenCode:

   ```powershell
   opencode auth login nvidia --method key
   ```

   Paste the key when prompted.

6. Start OpenCode and choose a model:

   ```powershell
   opencode
   ```

   Then type `/models` and pick an `nvidia/...` model.

Details: [NVIDIA Build API keys](https://build.nvidia.com/settings/api-keys) · [NVIDIA NIM models](https://build.nvidia.com/models)

### Google Gemini

Google AI Studio creates a default project and key for new users after accepting the terms.

1. Open **https://aistudio.google.com/apikey** and sign in with your Google account.
2. Accept the Terms of Service if asked. New users get a default Google Cloud project and an API key automatically.
3. If you already use Google Cloud, AI Studio will not create a default project. Go to **Dashboard → Projects → Import projects**, select your project, and import it first.
4. On the **API Keys** page, click **Create API key**, name it, choose the project, and click **Create key**.
5. Copy the key and store it somewhere safe.
   - New keys created in AI Studio are "auth keys" bound to a service account and restricted to the Gemini API by default. Old unrestricted "standard" keys may be rejected — create a new key if yours fails.
6. Connect it to OpenCode:

   ```powershell
   opencode auth login google --method key
   ```

   Paste the key when prompted.

7. Start OpenCode and choose a model:

   ```powershell
   opencode
   ```

   Then type `/models` and pick a `google/...` model (for example `google/gemini-3.5-flash-lite`).

Details: [Create a Gemini API key](https://aistudio.google.com/apikey) · [Using Gemini API keys](https://ai.google.dev/gemini-api/docs/api-key)

Full click-by-click versions of both walkthroughs are in [docs/API-KEYS.md](docs/API-KEYS.md).

---

## How to use it all

Once installed, the everyday loop is simple:

1. `cd` into the folder you want to work in.
2. Run `opencode`.
3. Type what you want in plain English.
4. Review the proposed changes and approve or reject them.
5. Press **Tab** to switch between **build** mode (can change files) and **plan** mode (read-only).
6. Later, run `opencode -c` to continue the last session.

Inside OpenCode: `/help` lists commands, `/connect` adds a provider, `/models` picks a model, `/undo` rolls back, `Ctrl+C` stops, `exit` leaves.

- **Memory plugin:** just talk naturally — say "remember that…" and ask "what do you remember about…". It works silently between sessions.
- **REA:** ask it to inspect a program and *show the evidence*. It handles native `.exe`/`.dll` files, JavaScript/Electron apps, .NET assemblies, and websites. See [Use REA](#use-rea) below.
- **API keys:** get your own free NVIDIA/Gemini keys and connect with `opencode auth login <provider> --method key`. See [Get your own API keys](#get-your-own-api-keys-free).
- **Phone:** install the app and pair with `opencode pair --remote`. The phone is a remote control; the PC must stay on.
- **Maintenance:** `opencode upgrade`, REA setup refresh, and the `verify.ps1` checkup.

Full walkthrough — including prompt examples, workflows, troubleshooting, and phone use — is in **[docs/HOW-TO-USE.md](docs/HOW-TO-USE.md)**.

---

## Use REA

Start OpenCode in the folder you want to work in:

```powershell
cd "C:\Users\<your-name>\Documents\some-project"
opencode
```

Then ask, for example:

> Use REA to inspect this program and explain what it does. Show me the evidence.

REA returns evidence — the facts it actually found — plus any limitations on what it could see.

Useful commands inside OpenCode:

| Command | What it does |
| --- | --- |
| `/help` | Show all commands. |
| `/connect` | Add or change a provider account. |
| `/models` | Choose a model. |
| `Tab` | Switch between build mode and read-only plan mode. |
| `Ctrl+C` | Stop the assistant. |
| `exit` | Leave OpenCode. |

---

## Use it from your phone (iOS and Android)

The mobile app is a **remote control** for the OpenCode running on your Windows PC — it is not a separate assistant. Your PC must stay on; the phone just shows and steers your sessions.

**Install the app**

- **Android:** [Google Play — OpenCode](https://play.google.com/store/apps/details?id=ai.opencode.mobilecode). Check the developer is **Anomaly Innovations, Inc.**
- **iPhone:** [TestFlight public beta](https://testflight.apple.com/join/M9eFEE1q) (install TestFlight first).

**Pair it with your PC**

On your Windows PC, in PowerShell:

```powershell
opencode pair --remote
```

Scan the QR code with the app (or paste the one-time link). The code/link works **once** and expires in **5 minutes**. `--remote` works from any network.

For **same Wi-Fi only**, run this once on the PC:

```powershell
opencode service set hostname 0.0.0.0
```

then run `opencode pair` and scan the code.

**Notes**

- The PC must stay powered on. Closing PowerShell is fine.
- Pairing lasts 30 days; re-pair when it expires.
- No API keys go on the phone — they stay on the PC.
- Never share the QR code, pairing link, or service password.

Full details: [docs/MOBILE-SETUP.md](docs/MOBILE-SETUP.md).

---

## Keep it updated

```powershell
opencode upgrade
npx --yes rea-agents@latest setup --client opencode --yes
npx --yes rea-agents@latest doctor --client opencode --json
```

---

## Troubleshooting

| Symptom | Fix |
| --- | --- |
| `'node' is not recognized` | Close PowerShell and open a new window. If still failing, reinstall Node.js from https://nodejs.org (LTS). |
| `'opencode' is not recognized` | New PowerShell window. Verify you installed `@opencode/cli`, not `opencode-ai`. |
| `winget is not recognized` | Install tools manually using [LINKS-AND-MANUAL-SETUP.md](LINKS-AND-MANUAL-SETUP.md). |
| Ghidra download is slow | It is about 543 MB. Wait, or use the direct link in [LINKS-AND-MANUAL-SETUP.md](LINKS-AND-MANUAL-SETUP.md). |
| REA reports Ghidra/Java missing | Recheck the `GHIDRA_INSTALL_DIR` and `JAVA_HOME` paths and rerun the REA setup command. |
| API key rejected | Create a fresh key at the provider's site and reconnect with `opencode auth login <provider> --method key`. |

Full troubleshooting: [START-HERE.md](START-HERE.md#troubleshooting).

---

## Security

- API keys are credentials. Never commit them, paste them in issues, or send them to anyone.
- This repository contains **no keys, passwords, or personal configuration**.
- A [.gitignore](.gitignore) is included to help prevent accidental commits of local secrets.
- OpenCode stores connected credentials in its local database, not in this repository. Manage them with `opencode auth list`, `opencode auth switch`, and `opencode auth logout`.

---

## License

[MIT](LICENSE)
