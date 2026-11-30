# Start here — the simple way

This is the whole setup: **the OpenCode Windows app on your PC, the OpenCode app on your phone, and your own AI accounts.** It works like any other AI app — you download it, open it, sign in, and talk to it.

There is no command line in this guide. You do not type commands. You click buttons.

---

## If someone told you to paste `powershell -ExecutionPolicy Bypass -File .\install.ps1`

Ignore it. That is an old instruction and it only works if you already opened PowerShell inside the extracted folder. **You do not need to type anything into PowerShell.**

For the optional extras, go to the GitHub page, download the current ZIP, extract it, and **double-click `SETUP-EXTRAS.bat`**. For everything else, just use the Windows app.

---

## Will it work on an older gaming PC?

Yes — if it is **64-bit Windows 10 (version 1809 or newer)** or Windows 11, with at least **4 GB RAM** (8 GB is better) and about **10 GB free space**. To check your Windows version, press Windows key + R, type `winver`, press Enter.

The reverse-engineering extras work on Windows, with one limit: REA can inspect programs read-only on Windows, but cannot save Ghidra annotations or use Hopper-only features. Normal chatting is unaffected.

---

## 1. Install the Windows app

1. On your PC, open your browser.
2. Go to: **https://opencode.ai/desktop**
3. Click **Download for Windows (x64)**.
4. When the download finishes, open the file it downloaded.
5. Click **Next**, then **Install**, then **Finish**.
   - If Windows asks "Do you want to allow this app?" click **Yes**.
6. Open **OpenCode** from the Start menu.

You are done when the OpenCode app window opens.

---

## 2. Sign in

Inside the OpenCode app:

1. Look for **Connect a provider**, **Accounts**, or **Settings → Providers**.
2. Choose a provider (Google, OpenAI, Anthropic, etc.).
3. Sign in with **your own** account in the browser window that opens.
   - Never use anyone else's account.
4. If you do not want to sign in yet, OpenCode has free models you can try.

You are done when the app shows your account as connected.

---

## 3. Optional: add your own API keys

If you want more models, get **your own free keys**:

| Provider | Where to get a key |
| --- | --- |
| NVIDIA | https://build.nvidia.com/ → sign in → **Get API Key** |
| Google Gemini | https://aistudio.google.com/apikey → sign in → **Create API key** |

Then in the OpenCode app, go back to **Providers / Accounts**, choose the provider, and paste your key where it asks. Pick a model from the model selector.

**Never share your keys with anyone.**

Full click-by-click instructions are in [docs/API-KEYS.md](docs/API-KEYS.md).

---

## 4. Install the phone app

### Android

1. Open **Google Play**.
2. Search for **OpenCode**.
3. Make sure the developer says **Anomaly Innovations, Inc.**
4. Tap **Install**.

### iPhone

1. Install **TestFlight** from the App Store.
2. Open this link on your iPhone: https://testflight.apple.com/join/M9eFEE1q
3. Tap **Start Testing / Accept**.
4. Install **OpenCode** from TestFlight.

---

## 5. Pair the phone with the PC

1. On your **PC**, open the OpenCode app.
2. Go to **Settings → Pairing**.
3. Click **Show details**.
4. A QR code appears.
5. On your **phone**, open the OpenCode app and choose **Scan QR code**.
6. Scan the code on your PC screen.

That's it. Your PC sessions now appear on your phone.

**Important:** the phone is a remote control. The assistant runs on your PC, so keep the PC on while using the phone.

The QR code works once and expires after 5 minutes. If it expires, go back to **Settings → Pairing** and show details again. Never share the QR code with anyone.

More detail: [docs/MOBILE-SETUP.md](docs/MOBILE-SETUP.md)

---

## 6. How to use it

In the OpenCode app on your PC:

1. Click **New session** (or the + button).
2. Type what you want in plain English, like:
   > Explain what this project does and write a README.
3. OpenCode suggests changes. You approve or reject them. You are always in control.
4. Keep chatting — follow-up questions keep the context.
5. Later, open an old session to continue it.

OpenCode can read files, write code, run commands, look at websites, and help with almost any computer task. Just ask in plain English.

From the phone, you can open sessions, send messages (even by voice), and approve or reject actions.

---

## 7. If something is wrong

| What you see | What to do |
| --- | --- |
| Phone will not connect | Make sure the PC is on. Scan a fresh QR code from Settings → Pairing. |
| QR code expired | It only lasts 5 minutes — show details again. |
| App will not open | Restart the PC and open the app again. |
| Sign-in failed | Try again with your own account, or use the free models. |
| Key rejected | Create a new key at the provider's website and paste it again. |

---

## One-time extras setup (optional, but it works on your PC)

If you want the same deeper tools I have — long-term memory and REA (the x-ray glasses for programs) — there is nothing complicated to type:

1. In the folder you downloaded from GitHub, find the file **SETUP-EXTRAS.bat**.
2. **Double-click it.**
3. Click **Yes** if Windows asks permission.
4. Wait. A black window shows progress. The big download takes a few minutes. Do not close it.
5. When it says it is finished, close the window. **The easiest next step is to restart the PC.** That reloads everything cleanly. If you would rather not, close OpenCode completely and open it again — the new tools only load on a fresh start. Then use the app like normal.

That is all. After this one-time step, the OpenCode app has the memory plugin and REA available. You still just type messages in the app.

- The extras need about **10 GB of free space** and internet.
- Ghidra and Java install quietly in the background. You do not open them.
- On Windows, REA's native binary analysis has some limits, but JavaScript/web analysis and general use work fine.

You do **not** need this to chat with OpenCode. It is only for the deeper reverse-engineering tools.

### Advanced extras (optional — skip this)

The other docs in this repo cover the details: command-line setup, the memory plugin, REA, Ghidra, and Java. You do **not** need any of that to use OpenCode like a normal AI app. Come back only if you want those extras later.

- [README.md](README.md)
- [docs/OLDER-PC.md](docs/OLDER-PC.md)
- [docs/HOW-TO-USE.md](docs/HOW-TO-USE.md)
- [docs/API-KEYS.md](docs/API-KEYS.md)
- [docs/MOBILE-SETUP.md](docs/MOBILE-SETUP.md)
