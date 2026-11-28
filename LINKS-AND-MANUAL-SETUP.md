# Links and manual setup — every step, click by click

Use this file if you want to install each piece yourself, or if the automatic installer fails at a step. Everything here comes from the official sources.

---

## The official links

| What | Link | What you get there |
| --- | --- | --- |
| Node.js | https://nodejs.org/ | The big green **LTS** button downloads the installer for Windows. |
| Java 25 (Amazon Corretto) | https://downloads.corretto.aws/ | Click **Download v.25**, then choose the Windows x64 **.msi**. |
| Direct Java 25 .msi | https://corretto.aws/downloads/latest/amazon-corretto-25-x64-windows-jdk.msi | Downloads the installer file directly. |
| Java 25 Windows instructions | https://docs.aws.amazon.com/corretto/latest/corretto-25-ug/windows-install.html | Official step-by-step from Amazon. |
| Ghidra 12.2 release page | https://github.com/NationalSecurityAgency/ghidra/releases/tag/Ghidra_12.2_build | The release page; scroll to **Assets** for the zip. |
| Direct Ghidra 12.2 zip | https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_12.2_build/ghidra_12.2_PUBLIC_20261016.zip | Downloads the ~543 MB zip directly. |
| OpenCode documentation | https://opencode.ai/docs | Official docs for commands and features. |
| REA website | https://rea.tools/ | Guides and examples for the x-ray tool. |
| REA setup documentation | https://github.com/morluto/rea/blob/main/docs/getting-started/installation.md | Official setup instructions. |
| Memory plugin page | https://www.npmjs.com/package/opencode-mem | Information about the notebook plugin. |

---

## First, learn three tiny computer skills

Everything below assumes these. None are hard.

### A. Open a web page

1. Click the browser icon (Edge, Chrome, Firefox).
2. Click in the long white box at the top — that is the **address bar**.
3. Type the link (for example `https://nodejs.org/`) and press **Enter**.

### B. Find what you downloaded

Downloads almost always land in a folder called **Downloads**:

1. Open **File Explorer** (the yellow folder icon).
2. Click **Downloads** on the left side.
3. Your downloaded files are there.

### C. Paste a command into PowerShell

1. Select the command text with your mouse, press **Ctrl+C** to copy.
2. Click inside the PowerShell window.
3. Press **Ctrl+V** (or right-click the window) to paste, then press **Enter** to run it.

---

## Manual step 1 — Install Node.js

**Why:** it is the engine the other installers need.

1. Open https://nodejs.org/ in your browser.
2. Click the big green button labelled **LTS** (Long-Term Support = the stable version). A file called something like `node-v26...-x64.msi` downloads.
3. Open **File Explorer → Downloads** and **double-click** that file.
4. A Windows installer window opens. Click **Next**, then **Next**, then **Install**.
5. If Windows asks "Do you want to allow this app?" click **Yes**.
6. When it says the installation is complete, click **Finish**.
7. **Close PowerShell and open a new one** so Windows sees the new program.
8. In the new window, paste:

```powershell
node --version
npm --version
```

**You are done** when two version numbers appear.

**Alternative:** if you prefer typing one line, paste this into PowerShell and skip steps 2–6:

```powershell
winget install --id OpenJS.NodeJS.LTS --exact --accept-source-agreements --accept-package-agreements
```

`winget` is Windows' own app installer. If it says "winget is not recognized", use the browser steps above.

---

## Manual step 2 — Install OpenCode

**Why:** this is the assistant.

Node.js installed a helper called `npm`. Paste this into PowerShell and press Enter:

```powershell
npm install -g @opencode/cli
```

**What it does:** `npm` is the app store for Node tools; `install` fetches the program; `-g` makes it usable from any folder; `@opencode/cli` is the official current package name.

**Check** in a new PowerShell window:

```powershell
opencode --version
```

**You are done** when a version like `opencode v2.x.x` appears.

> Do not use `npm install -g opencode-ai`. That installs an older version.

---

## Manual step 3 — Sign in with your own account

**Why:** the assistant needs access to an AI model. Free models exist, so you do not have to pay.

1. Paste this and press Enter:

```powershell
opencode auth login
```

2. A list of providers appears (Google, OpenAI, Anthropic, etc.). Use the arrow keys to pick one and press Enter.
3. A browser window opens. Sign in with **your own** account, exactly as you would on any website.
4. When the browser says you are signed in, go back to PowerShell. It reports that the account is connected.

**Check:**

```powershell
opencode auth list
```

**You are done** when your account is listed.

You can skip this at first and use free models. To sign in later, type `/connect` inside OpenCode.

---

## Manual step 4 — Install the memory plugin

**Why:** it gives the assistant a notebook so it remembers between sessions.

Paste:

```powershell
opencode plugin add opencode-mem
```

**What it does:** downloads the add-on and registers it with OpenCode.

**Check:**

```powershell
opencode plugin list
```

**You are done** when `opencode-mem` appears in the list.

---

## Manual step 5 — Install Java 25

**Why:** Ghidra needs Java to run.

1. Open https://downloads.corretto.aws/ in your browser.
2. Click **Download v.25**.
3. On the page that opens, find the row **Windows x64** and the column **JDK**, and click the file ending in **.msi** (or use the direct link above).
4. Open **File Explorer → Downloads** and double-click the `.msi` file.
5. Click **Next**, then **Install**, then **Finish**. Click **Yes** if Windows asks for permission.
6. Find where Java was installed. Usually:

```powershell
Get-ChildItem "C:\Program Files\Amazon Corretto" -Directory
```

**Write down the full folder path** that is printed — for example `C:\Program Files\Amazon Corretto\jdk25.0.5_1`. You need it in step 7.

**Check** in a new PowerShell window:

```powershell
java -version
```

**You are done** when the output mentions version 25.

**Alternative one-line install:**

```powershell
winget install --id Amazon.Corretto.25.JDK --exact --accept-source-agreements --accept-package-agreements
```

---

## Manual step 6 — Install Ghidra 12.2

**Why:** this is the x-ray machine that takes programs apart. REA drives it; you do not open it yourself.

1. Open https://github.com/NationalSecurityAgency/ghidra/releases/tag/Ghidra_12.2_build in your browser.
2. Scroll down to the section called **Assets** (you may need to click the small arrow to expand it).
3. Find the file named `ghidra_12.2_PUBLIC_20261016.zip` (about 543 MB) and click it.
   - Your browser may warn "This file isn't commonly downloaded." Click **Keep** or **Download anyway** — this is the official NSA release.
   - Or use the direct zip link from the table at the top.
4. Wait for the download to finish. Open **File Explorer → Downloads** to see it.
5. Create the destination folder if it does not exist:
   - In File Explorer, go to **This PC → Local Disk (C:)**.
   - Right-click in an empty area → **New → Folder** → name it `Tools`.
6. Right-click the downloaded zip → **Extract All** → in the box that appears, type `C:\Tools` → click **Extract**.
7. Wait for extraction. You should now have `C:\Tools\ghidra_12.2_PUBLIC`.

**Check:**

```powershell
Test-Path "C:\Tools\ghidra_12.2_PUBLIC\support\launch.bat"
```

**You are done** when it prints `True`.

---

## Manual step 7 — Connect REA to OpenCode

**Why:** REA is the bridge between the assistant and Ghidra. This step also installs the "skill" — instructions teaching the assistant how to use the x-ray properly.

1. Open a PowerShell window and paste these two lines, replacing the paths with the **actual folders on your computer** from steps 5 and 6:

```powershell
$env:GHIDRA_INSTALL_DIR = "C:\Tools\ghidra_12.2_PUBLIC"
$env:JAVA_HOME = "C:\Program Files\Amazon Corretto\jdk25.0.5_1"
```

**What these do:** they tell REA where Ghidra and Java live. The `$env:` prefix makes them temporary notes for this window only. REA reads and saves them during setup.

2. Then paste:

```powershell
npx --yes rea-agents@latest setup --client opencode --yes
```

**What each part means:**
- `npx` — runs a tool without permanently installing it.
- `--yes` — agrees to download the tool.
- `rea-agents@latest` — the official REA package, newest version.
- `setup` — the setup routine.
- `--client opencode` — set this up for OpenCode specifically.
- `--yes` — approve the setup plan without questions.

**Check:**

```powershell
opencode mcp list
```

**You are done** when a server named `rea` appears.

Deeper check:

```powershell
npx --yes rea-agents@latest doctor --client opencode --provider ghidra --json
```

Look for `"healthy": true`. If Ghidra fails, one of the two paths in line 1 is wrong.

**Restart OpenCode** after this step so it notices the new tools.

---

## Manual step 8 — Verify and start

From the `opencode-buddy-setup` folder:

```powershell
powershell -ExecutionPolicy Bypass -File .\verify.ps1
```

You want PASS on every line. Then start the assistant:

```powershell
opencode
```

Type `/help` inside it to see what you can do, and `exit` to leave.

---

## If a step fails

| Problem | Fix |
| --- | --- |
| `'node' is not recognized` | Close PowerShell, open a new window, retry. If still failing, reinstall Node.js using the browser steps in manual step 1. |
| `'opencode' is not recognized` | New PowerShell window. Check you used `@opencode/cli`, not `opencode-ai`. |
| `winget is not recognized` | Use the browser/click steps instead of the winget alternatives. |
| Ghidra download fails | Use the direct zip link in the table. Keep the downloaded file if your browser warns about it. |
| REA says Ghidra/Java missing | Recheck the two `$env:` paths in manual step 7 and rerun that step. |
| Can't sign in | `opencode auth list` shows what is connected; `opencode auth login` connects a new account. |
| Anything else | Run `verify.ps1` and read the FAIL line, then check https://opencode.ai/docs or https://rea.tools/. |
