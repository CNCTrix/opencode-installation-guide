# How to use everything (day to day)

This guide assumes installation is finished. If it is not, start with [README.md](../README.md).

---

## 1. The everyday loop

1. **Open a terminal** in the folder you want to work in.
   - In File Explorer, click the address bar, type `powershell`, press Enter.
   - Or open PowerShell and `cd` into the folder:
     ```powershell
     cd "C:\Users\<your-name>\Documents\my-project"
     ```
2. **Start OpenCode:**
   ```powershell
   opencode
   ```
3. **Type what you want in plain English.** No special syntax is needed.
   > Explain what this project does, then add a README for it.
4. **Watch it work.** Proposed file changes appear as diffs. Commands wait for your approval.
5. **Approve, edit, or reject** each action. Nothing happens without your say-so (unless you change permissions).
6. **Continue later:** reopen in the same folder and type `opencode -c` to continue the last session.

### Two modes

Press **Tab** inside OpenCode to switch:

| Mode | Meaning |
| --- | --- |
| **build** (default) | Can change files and run commands. |
| **plan** | Read-only — it investigates and proposes, but changes nothing. |

Use **plan** when you want to understand something before letting it touch your files.

---

## 2. Command cheat sheet (inside OpenCode)

| Type | What it does |
| --- | --- |
| `/help` | List all commands. |
| `/connect` | Add or change an AI provider/account. |
| `/models` | Choose which model to use. |
| `/commands` | See custom commands. |
| `/undo` | Roll back a recent change. |
| `Tab` | Switch build / plan mode. |
| `Ctrl+C` | Stop the assistant mid-action. |
| `exit` or `Ctrl+D` | Leave OpenCode. |

Outside OpenCode, in PowerShell:

```powershell
opencode                    # start in current folder
opencode -c                 # continue last session
opencode run "question"     # one-off answer, no full-screen interface
opencode mini               # minimal interface
opencode auth list          # see connected accounts
opencode upgrade            # update OpenCode
```

---

## 3. Getting good answers

- **Be specific about the goal**, not the steps: "Make the login page remember me" rather than "edit line 42".
- **Ask for evidence** when you want facts: "Show me where the code does that."
- **Use plan mode** for unfamiliar code: press Tab, ask, then switch back to build when you approve the approach.
- **Give context**: mention the file, app, or program you mean.
- **Iterate**: follow-up questions keep the same context — "Now do the same for the settings screen."
- **Stop it** with Ctrl+C if it goes in the wrong direction, then correct it.

---

## 4. The memory plugin (notebook)

The `opencode-mem` plugin stores context between sessions. You do not need to do anything special to use it.

Try:

> Remember that this project uses Python and I prefer short functions.

or

> What do you remember about my preferences from earlier sessions?

**Tips**

- State preferences clearly so they are easy to recall later.
- It is a convenience, not a guaranteed archive — important facts should still live in your project files.
- Check it is installed with `opencode plugin list`.
- Its settings file is created on first run; defaults are fine. You can edit it later if you want to change storage location or background note-taking.

---

## 5. REA — looking inside programs

REA gives OpenCode tools for reverse engineering. Ghidra and Java run quietly in the background — you do not open them yourself. Keep the PC awake during analysis.

**Works on**

- Native Windows programs and DLLs (`.exe`, `.dll`)
- JavaScript and Electron applications
- .NET assemblies
- Websites and web applications
- Firmware and mobile app packages in many cases

**Good prompts**

> Use REA to inspect this .exe and explain what it does. Show me the evidence.

> Understand how the search feature in this app works, without using its source code. Build a similar feature in my project.

> Compare this version of the program with the previous one and tell me what changed.

> Find the function that handles license checking and show me the decompiled code.

> Look at this website and explain how its login flow works.

**Understanding the results**

- **Evidence** = the actual facts REA found (addresses, decompiled code, strings, calls). Check it — do not take conclusions on faith.
- **Limitations** = things REA could not see or could not be sure about. They are normal; a tool that hides its limits is less trustworthy.
- Different targets need different analysis engines. If one approach fails, ask it to try another (for example static JavaScript analysis instead of Ghidra).

**Check health any time:**

```powershell
npx --yes rea-agents@latest doctor --client opencode --json
```

---

## 6. Providers, models, and API keys

OpenCode has free models to start. To bring your own:

1. Get **your own** key:
   - NVIDIA: [docs/API-KEYS.md](API-KEYS.md#1-nvidia-nim-free-prototyping-endpoints)
   - Gemini: [docs/API-KEYS.md](API-KEYS.md#2-google-gemini-google-ai-studio)
2. Connect it:
   ```powershell
   opencode auth login nvidia --method key
   opencode auth login google --method key
   ```
3. In OpenCode, type `/models` and pick a `nvidia/...` or `google/...` model.
4. Switch accounts with `opencode auth switch <provider> <label>`; remove with `opencode auth logout`.

**Never share keys or paste them into chat/code/repos.**

---

## 7. Phone app (remote control)

The app shows and steers sessions that run on your PC. The PC must stay on.

| Phone | Install |
| --- | --- |
| Android | Google Play → **OpenCode** by **Anomaly Innovations, Inc.** |
| iPhone | TestFlight → https://testflight.apple.com/join/M9eFEE1q |

**Pair:** on the PC run `opencode pair --remote`, scan the QR code in the app. One-time link, expires in 5 minutes. See [MOBILE-SETUP.md](MOBILE-SETUP.md) for same-Wi-Fi setup and troubleshooting.

**What you can do from the phone**

- Open any recent session and continue it.
- Send new prompts, including by voice ("call" a session and speak).
- Approve or reject tool calls.
- See results when a task finishes.

**Limits**

- Pairing lasts 30 days; re-pair after that.
- Changing the PC's service password signs out the phone.
- Never share the QR code, pairing link, or password.
- Approving on the phone still acts on real files on the PC.

---

## 8. Keeping everything healthy

| Task | Command |
| --- | --- |
| Update OpenCode | `opencode upgrade` |
| Refresh REA | `npx --yes rea-agents@latest setup --client opencode --yes` (then restart OpenCode) |
| REA health check | `npx --yes rea-agents@latest doctor --client opencode --json` |
| Full installation checkup | `powershell -ExecutionPolicy Bypass -File .\verify.ps1` |
| List plugins | `opencode plugin list` |
| List MCP servers | `opencode mcp list` |

---

## 9. Quick troubleshooting

| Symptom | Fix |
| --- | --- |
| Command not recognized | Open a new PowerShell window. |
| No model available | Run `/connect` and `/models`. |
| API key rejected | Create a fresh key and reconnect with `opencode auth login <provider> --method key`. |
| REA tools missing | Restart OpenCode; run the REA doctor command above. |
| Ghidra/Java unavailable | Recheck the `GHIDRA_INSTALL_DIR` and `JAVA_HOME` paths and rerun setup. |
| Phone will not connect | PC must be on; re-pair with `opencode pair --remote`. |
| Something else | Run `verify.ps1` and read the FAIL line. |

---

## 10. Example workflows

**Coding task**

1. `cd` into the project → `opencode`
2. Press Tab → plan mode. Ask: "How would you add a dark mode to this app?"
3. Review the plan. Press Tab → build mode. Ask: "Do it."
4. Approve changes, run tests, use `/undo` if needed.

**Understanding a program**

1. Point OpenCode at the folder containing the program.
2. Ask: "Use REA to explain how this program works and show the evidence."
3. Ask follow-ups about specific functions or behaviours.
4. Check the evidence and limitations before relying on conclusions.

**From your phone**

1. Leave the PC running with OpenCode available.
2. Open the app; scan a fresh pairing QR from `opencode pair --remote` if needed.
3. Send a small, verifiable task first — for example "summarize the last session".
4. Approve or reject actions on the phone; check results on the PC.
