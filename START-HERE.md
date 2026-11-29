# Start here — the complete guide

## What this is, in plain English

This installs a helpful assistant inside **your own computer**. You type a question in a black text window and it answers — it can read files, write code, and run programs. It is called **OpenCode**.

We also add:

- **A notebook** — the memory plugin, so it remembers things between sessions.
- **X-ray glasses** — a tool called REA that lets it look *inside* other programs and work out how they function, even without source code.
- **The x-ray machine** — a free program called **Ghidra**, plus **Java**, which is the fuel Ghidra needs to run.

### You do NOT need a second computer

There is no "host PC" to buy, rent, or set up. **The computer you are sitting at is the whole setup.** Nothing is in the cloud, nothing has to stay switched on for anyone else, and no other computer is involved. When your machine is off, everything is off — that is normal. Each person gets their own copy on their own machine; the machines are not connected.

### What you will be able to do

> Use REA to look inside this program and tell me what it does. Show me the evidence.

The assistant investigates and shows you what it found, including any limits on what it could see.

---

## Contents

- [Before you begin](#before-you-begin)
- [Official links and click-by-click instructions](#official-links-and-click-by-click-instructions)
- [The easy way: run the installer](#the-easy-way-run-the-installer)
- [The manual way: every step explained](#the-manual-way-every-step-explained)
- [What all these words mean](#what-all-these-words-mean)
- [How to use it day to day](#how-to-use-it-day-to-day)
- [Keeping it updated](#keeping-it-updated)
- [Troubleshooting](#troubleshooting)

---

## Before you begin

| Requirement | Why |
| --- | --- |
| Windows 10 or 11 | These instructions are for Windows. |
| Internet connection | Tools are downloaded from their official websites. |
| About 10 GB free space | Ghidra is large (~550 MB download). |
| 30–60 minutes | Mostly waiting for downloads. |
| An AI account (optional at first) | OpenCode includes free models, so you can try it before signing in. |

You will receive a zip file called `opencode-buddy-setup.zip`. A zip is a box that holds several files. Put it in **Documents**, right-click → **Extract All** → **Extract**, and keep all the files in the folder together. It contains:

| File | What it is |
| --- | --- |
| `START-HERE.md` | This guide. |
| `SHARE-THIS.txt` | A short plain-text version of the steps. |
| `LINKS-AND-MANUAL-SETUP.md` | **Official download links and every step shown click by click** — open this if you are not sure what to click, or if the installer fails. |
| `install.ps1` | The installer — does the whole setup for you. |
| `verify.ps1` | The checkup — tells you if everything worked. |

---

## Official links and click-by-click instructions

Every tool comes from an official source. The links are collected in **`LINKS-AND-MANUAL-SETUP.md`**, which also walks through each download one click at a time — what button to press, where the downloaded file goes, how to run an installer, how to unzip Ghidra, and how to paste commands into PowerShell.

The short version:

| What | Official link |
| --- | --- |
| Node.js | https://nodejs.org/ — click the green **LTS** button |
| Java 25 | https://downloads.corretto.aws/ — **Download v.25** → Windows x64 .msi |
| Direct Java 25 installer | https://corretto.aws/downloads/latest/amazon-corretto-25-x64-windows-jdk.msi |
| Ghidra 12.2 | https://github.com/NationalSecurityAgency/ghidra/releases/tag/Ghidra_12.2_build — **Assets** → the `ghidra_12.2_PUBLIC_...zip` file |
| Direct Ghidra zip | https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_12.2_build/ghidra_12.2_PUBLIC_20261016.zip |
| OpenCode docs | https://opencode.ai/docs |
| REA website | https://rea.tools/ |
| REA setup docs | https://github.com/morluto/rea/blob/main/docs/getting-started/installation.md |

Open `LINKS-AND-MANUAL-SETUP.md` in a text editor for the full click-by-click version of every step.

---

## The easy way: run the installer

The installer does steps 2, 3, 5, 6, 7, and 8 of the manual section below. Only the sign-in is yours, because it uses your own account.

### 1. Open PowerShell in the folder

1. Open **File Explorer** and go into the `opencode-buddy-setup` folder.
2. Click in the **address bar** at the top, type `powershell`, and press **Enter**.

A blue or black window opens. This is **PowerShell** — a window where you type instructions instead of clicking buttons.

### 2. Run the installer

Copy this whole line, paste it into the window, and press **Enter**:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

**What the line does:** `-ExecutionPolicy Bypass` tells Windows it is fine to run this local script. `-File .\install.ps1` points at the installer in this folder.

### 3. Watch it work

You will see numbered steps, each printing a green **OK** or a warning. Do not close the window — the Ghidra download takes a few minutes.

| # | Step | What it actually does |
| --- | --- | --- |
| 1 | Environment check | Confirms the system is supported and whether `winget` is available. |
| 2 | Node.js | Installs the current LTS version if missing or too old — the engine the other installers need. |
| 3 | OpenCode | Downloads the official CLI and makes it usable from any folder. |
| 4 | Memory plugin | Adds the long-term notebook to OpenCode. |
| 5 | Java 25 | Installs a JDK — the fuel Ghidra needs. |
| 6 | Ghidra 12.2 | Downloads from the official GitHub release and unpacks into `C:\Tools`. |
| 7 | REA | Registers its MCP connection with OpenCode, saves the Ghidra/Java paths, and installs its skill. |
| 8 | Final check | Confirms the commands and skill are in place. |

### 4. Finish

When it finishes you will see `All steps completed` and a **NEXT:** section. Then:

1. Open a **new** PowerShell window.
2. Run `opencode auth login` and sign in with your own account ([Step 4](#step-4--sign-in-to-an-ai-provider)).
3. Run the checkup: `powershell -ExecutionPolicy Bypass -File .\verify.ps1`

If any line says **FAIL**, see [Troubleshooting](#troubleshooting).

---

## The manual way: every step explained

Do these in order. If you used the installer, skip to [Step 4](#step-4--sign-in-to-an-ai-provider) and [Step 9](#step-9--verify-everything).

### Step 1 — Open PowerShell

1. Press **Windows key + X**.
2. Choose **Terminal** or **PowerShell**.
3. A prompt appears, like `PS C:\Users\your-name>`.

**What this is:** a text-based control panel for Windows. Everything below is typed here instead of clicked.

**Check:** type `echo hello` and press Enter. It prints `hello`.

---

### Step 2 — Install Node.js

**What it is:** a program that runs JavaScript outside a browser. We do not write JavaScript — we only need its installer, `npm`, to fetch our tools.

```powershell
winget install --id OpenJS.NodeJS.LTS --exact --accept-source-agreements --accept-package-agreements
```

**What the command does:** `winget install` asks Windows to install an app. `OpenJS.NodeJS.LTS` is the current Long-Term Support (stable) release. `--exact` prevents a similar-name match. The `--accept-...` flags pre-approve the license prompts.

**Check:** close and reopen PowerShell (this refreshes PATH), then:

```powershell
node --version
npm --version
```

Two version numbers should appear. Any current version is fine.

---

### Step 3 — Install OpenCode

```powershell
npm install -g @opencode/cli
```

**What the command does:** `npm install` downloads a package. `-g` means **global**, so the program works from any folder. `@opencode/cli` is the official name of the current OpenCode command-line tool.

> Older tutorials use `npm install -g opencode-ai`. That is an older version. Use the command above.

**Check:** in a new PowerShell window:

```powershell
opencode --version
```

You should see something like `opencode v2.x.x`.

---

### Step 4 — Sign in to an AI provider

```powershell
opencode auth login
```

**What the command does:** shows a list of providers (Google, OpenAI, Anthropic, and more). Pick one and follow the prompts — usually a browser opens for sign-in. An account is like logging into a website; use **your own** login, never anyone else's.

**Check:**

```powershell
opencode auth list
```

It shows the connected account.

You can skip this at first: OpenCode has free models. Sign in later any time by typing `/connect` inside OpenCode.

---

### Step 5 — Install the memory plugin

```powershell
opencode plugin add opencode-mem
```

**What the command does:** adds an add-on that stores notes between sessions, so the assistant can remember context next time.

**Check:**

```powershell
opencode plugin list
```

`opencode-mem` should appear.

The plugin creates its own settings file on first run. The defaults are fine; you can edit that file later if you want to change where data is stored or turn background note-taking on/off.

---

### Step 6 — Install Java 25

**What it is:** a runtime — a small engine some programs need. Ghidra is written in Java and requires Java 25.

```powershell
winget install --id Amazon.Corretto.25.JDK --exact --accept-source-agreements --accept-package-agreements
```

**What the command does:** installs Amazon Corretto, a free official build of Java 25.

**Check:** in a **new** PowerShell window:

```powershell
java -version
```

Version 25 should appear.

**Find the folder path** (needed in Step 8):

```powershell
Get-ChildItem "C:\Program Files\Amazon Corretto" -Directory
```

Copy the full path of the folder that contains a `bin` folder.

---

### Step 7 — Install Ghidra 12.2

**What it is:** a free tool that takes compiled programs apart so you can see what they do. REA controls it for you; you normally do not open it yourself.

The installer downloads this automatically. To do it manually:

1. Open: `https://github.com/NationalSecurityAgency/ghidra/releases/tag/Ghidra_12.2_build`
2. Under **Assets**, download `ghidra_12.2_PUBLIC_....zip` (~550 MB).
3. Create `C:\Tools` if needed.
4. Right-click the zip → **Extract All** → destination `C:\Tools`.
5. You should get `C:\Tools\ghidra_12.2_PUBLIC`.

**Check:**

```powershell
Test-Path "C:\Tools\ghidra_12.2_PUBLIC\support\launch.bat"
```

It should print `True`.

---

### Step 8 — Connect REA to OpenCode

**What REA does:** it bridges the AI assistant and the analysis tools. It adds special tools to OpenCode plus a "skill" — written instructions teaching the assistant how to investigate programs and report evidence.

First, tell REA where Ghidra and Java are on **this** computer. Replace the paths with the ones you found in Steps 6 and 7:

```powershell
$env:GHIDRA_INSTALL_DIR = "C:\Tools\ghidra_12.2_PUBLIC"
$env:JAVA_HOME = "C:\Program Files\Amazon Corretto\jdk25.x.x"
```

**What these lines do:** set temporary notes in this PowerShell window. REA reads them during setup and saves them for later use.

Then run the official setup:

```powershell
npx --yes rea-agents@latest setup --client opencode --yes
```

**Piece by piece:**
- `npx` — runs a tool without permanently installing it.
- `--yes` — agrees to download the tool.
- `rea-agents@latest` — the REA package, newest published version.
- `setup` — the setup routine.
- `--client opencode` — set this up for OpenCode specifically.
- `--yes` — approve the setup plan without questions.

Setup will register REA's MCP server with OpenCode ("MCP" is the standard plug-in connection for AI tools), install the `reverse-engineer-anything` skill, and save the Ghidra and Java paths.

**Check:**

```powershell
opencode mcp list
```

A server named `rea` should be listed.

Deeper health check:

```powershell
npx --yes rea-agents@latest doctor --client opencode --provider ghidra --json
```

Look for `"healthy": true`. If Ghidra reports a problem, recheck the two paths above.

**Restart OpenCode** afterward so it picks up the new tools.

---

### Step 9 — Verify everything

From the `opencode-buddy-setup` folder:

```powershell
powershell -ExecutionPolicy Bypass -File .\verify.ps1
```

Each piece prints PASS or FAIL. Green across the board means you are done — finish Step 4 if you have not signed in yet.

---

## Use it from your phone (optional)

The app is a **remote control** for OpenCode on your PC — it is not a separate assistant. Your PC must stay on; the phone shows and steers your sessions.

- **Android:** Google Play → **OpenCode** by **Anomaly Innovations, Inc.** (https://play.google.com/store/apps/details?id=ai.opencode.mobilecode)
- **iPhone:** install **TestFlight**, then open https://testflight.apple.com/join/M9eFEE1q

On the PC, in PowerShell:

```powershell
opencode pair --remote
```

Scan the QR code with the app (or paste the one-time link). It works once and expires in 5 minutes. `--remote` works from any network. For same Wi-Fi only, run `opencode service set hostname 0.0.0.0` once, then `opencode pair`.

Never share the QR code or pairing link. Full details: `docs/MOBILE-SETUP.md`.

---

## How to use everything

Once installation is done, read `docs/HOW-TO-USE.md`. It explains the everyday loop, all the commands, the memory plugin, REA prompts and evidence, providers/API keys, phone use, updates, troubleshooting, and example workflows.

---

## What all these words mean

Short dictionary — you do not need to memorize any of it.

| Word | Meaning |
| --- | --- |
| **PowerShell / terminal** | A text window where you type instructions to the computer. Like texting the computer. |
| **Command** | One line you type and press Enter on. |
| **PATH** | A list Windows keeps so it knows where to find programs when you type their name. Open a new window after installing something so Windows refreshes it. |
| **winget** | Windows' built-in app installer, used by typing. |
| **Node.js** | A small program other tools need in order to run. Like putting the engine in a car before driving. |
| **npm** | The app store for those tools, used by typing instead of clicking. |
| **OpenCode** | The AI assistant itself. |
| **Plugin** | An add-on for OpenCode. The memory plugin is its notebook. |
| **REA** | The x-ray glasses: tools that let the assistant inspect other programs. |
| **Skill** | A little instruction sheet that teaches the assistant how to use REA properly. It installs itself. |
| **MCP** | Just the wire connecting the assistant to REA. Nothing you need to manage. |
| **Ghidra** | The free program that actually takes other programs apart. REA drives it for you — you never open it yourself. |
| **Java / JDK 25** | The fuel Ghidra needs to run. Installed automatically. |
| **Account / login** | Like signing into a website. Use your own login — never anyone else's. |
| **Host PC** | Your own computer. There is no second computer involved. |

---

## How to use it day to day

### Start OpenCode

Go into the folder you want to work in:

```powershell
cd "C:\Users\<your-name>\Documents\some-project"
opencode
```

### Useful commands inside OpenCode

| Type | What it does |
| --- | --- |
| `/help` | Show all built-in commands. |
| `/connect` | Connect or change your AI provider/account. |
| `/models` | Choose which AI model to use. |
| `Tab` | Switch between **build** mode (can change files) and **plan** mode (read-only analysis). |
| `Ctrl+C` | Stop the assistant mid-action. |
| `exit` or `Ctrl+D` | Leave OpenCode. |

### Ask it to use REA

> Use REA to inspect this program and explain what it does. Show me the evidence.

or

> Find out how the search feature in this app works without using its source code.

REA works on native programs, JavaScript/Electron apps, .NET programs, and websites. It returns **evidence** — the actual facts it found — plus any limitations, so you can verify its work.

### Memory

The memory plugin works quietly in the background. You can say "remember that I prefer short answers" and it will be available in later sessions. Nothing special is needed.

---

## Keeping it updated

| What | Command | When |
| --- | --- | --- |
| Update OpenCode | `opencode upgrade` | Every few weeks. |
| Refresh REA | `npx --yes rea-agents@latest setup --client opencode --yes` | After a REA update, then restart OpenCode. |
| Check REA health | `npx --yes rea-agents@latest doctor --client opencode --json` | Whenever something feels off. |
| List plugins | `opencode plugin list` | Anytime. |

---

## Troubleshooting

### "`node` is not recognized"

The program was installed but Windows has not refreshed its program list. **Close PowerShell and open a new window.** If it still fails, reinstall Node.js from https://nodejs.org (LTS).

### "`opencode` is not recognized"

Same fix: open a new terminal. Also check you installed `@opencode/cli`, not the older `opencode-ai` package.

### `winget` is not recognized

Install the tools manually:

- Node.js: https://nodejs.org → download the **LTS** installer and run it.
- Java 25: https://aws.amazon.com/corretto/ → download the JDK 25 installer and run it.

Then continue from Step 3 onward.

### Ghidra download is slow or fails

It is a large file; let it finish. If it fails, download the zip from `https://github.com/NationalSecurityAgency/ghidra/releases/tag/Ghidra_12.2_build` and extract into `C:\Tools`, giving `C:\Tools\ghidra_12.2_PUBLIC`. Then repeat Step 8.

### REA says Ghidra or Java is unavailable

Usually one of the two paths is wrong. Confirm:

- `C:\Tools\ghidra_12.2_PUBLIC\support\launch.bat` exists.
- The `JAVA_HOME` folder contains `bin\java.exe`.

Then repeat Step 8 and restart OpenCode.

### "I don't see the REA tools in OpenCode"

Restart OpenCode after setup. If still missing:

```powershell
npx --yes rea-agents@latest doctor --client opencode --json
```

Follow the specific fix it prints.

### Sign-in problems

`opencode auth list` shows what is connected; `opencode auth login` adds or changes an account.

### Something else is broken

Run the checkup again:

```powershell
powershell -ExecutionPolicy Bypass -File .\verify.ps1
```

The FAIL line identifies the piece that needs attention, and the REA doctor command gives more detail.

---

**One last note:** this guide contains no passwords, no personal settings, and no paths from anyone else's machine. Everything installs fresh on this computer using official public sources. Use your own account and your own credentials.
