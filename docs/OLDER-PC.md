# Older gaming PC — what to expect and how to keep it fast

This setup works on older hardware as long as the PC is **64-bit Windows 10 build 1809 or later** (or Windows 11). An older GPU does not matter — none of these tools need a modern graphics card.

## One disk is fine

You do **not** need a second drive. On a single-disk PC, create a folder such as:

```
C:\Projects
```

and keep all your project folders there. OpenCode does not care which drive a project lives on — you simply open the app in that folder.

OpenCode chat sessions are **not** stored in your projects folder. They live in OpenCode's own data folder under your user profile (by default `C:\Users\<your-name>\.local\share\opencode`). The optional memory plugin also uses a sensible default on the system drive. Our installer puts Ghidra in `C:\Tools`. Nothing in this setup requires a `G:` drive.

If you want your projects in `Documents\Projects` instead, that works too. The path is entirely your choice.

## You do not need to know the specs first

The installer checks the machine itself. It does not matter whether the CPU is **AMD or Intel** — Node.js, Java 25, Ghidra, and REA all support 64-bit x64 from both manufacturers. You do not need to look up RAM speed, CPU model, or GPU model before starting.

If you are curious, press **Ctrl+Shift+Esc** to open Task Manager → **Performance** tab. But it is not required.

The only thing worth checking is that Windows is **64-bit** and at least **build 1809** (`winver`). If the PC is Windows-on-ARM rather than x64, stop and tell me — that needs a different setup.

## Minimum vs comfortable

| | Minimum | Comfortable |
| --- | --- | --- |
| RAM | 4 GB | 8 GB or more |
| CPU | 64-bit x64 | 4+ logical CPUs |
| Disk | ~10 GB free | SSD with 20 GB free |
| OS | Windows 10 build 1809+ | Windows 11 |

Check your Windows version: press **Windows key + R**, type `winver`, press Enter.

## What the installer does automatically

`SETUP-EXTRAS.bat` now detects the machine:

- **Under 8 GB RAM or 4 or fewer logical CPUs** → installs **Node.js 22** instead of Node 26. REA supports Node 22, and it is a safer choice on older machines.
- **Under 10 GB RAM** → sets a `GHIDRA_MAXMEM` user environment variable to cap Ghidra's Java heap:
  - under 6 GB RAM → `1G`
  - 6–10 GB RAM → `2G`
- It never overwrites a `GHIDRA_MAXMEM` value you already set yourself.

**Restart OpenCode (or sign out and back in to Windows) after setup** so the new environment variable is visible to the app.

## Practical tips for an older PC

1. **Use the Windows app normally.** Chatting uses very little local CPU — the model runs in the cloud.
2. **Close other heavy programs** before a Ghidra analysis: games, browsers with many tabs, video editors.
3. **Start with small targets.** Don't ask REA to analyze a huge game executable on a 4–8 GB machine. A small `.exe` or a JavaScript project is a better first test.
4. **Use same-Wi-Fi phone pairing** instead of `--remote` if you don't need to be away from home. Pair from **Settings → Pairing** in the desktop app.
5. **Choose lighter models** in `/models` if responses feel slow — for example a Flash/Lite model. Free models work fine.
6. **Keep Windows updated.** Windows 10 must be build 1809 or newer for Ghidra 12.2.
7. **Make sure Windows has a page file** enabled (the default is fine). Very low RAM with no page file causes crashes.
8. **Restart after installation** so Java, Node, and the memory cap are all picked up.
9. **If Ghidra is too slow**, skip the extras entirely. The Windows app still works as a normal AI assistant without them. Just don't run `SETUP-EXTRAS.bat`.

## GPU notes

An older GPU is fine — including **GTX 10-series cards** (1060, 1070, 1080, etc.), older GTX cards, or integrated graphics. This setup does **not** use the GPU for AI or analysis: the AI model runs in the cloud, and Ghidra's Java UI is not meaningfully GPU-accelerated. A GTX 10-series card will give the same result here as an RTX 30-series card.

If the desktop app looks sluggish, turn off transparency effects in Windows Settings → Personalization → Colors.

## Known limits on Windows

REA's Windows Ghidra support is read-only/experimental: it can inspect native PE `.exe`/`.dll` files, DOS MZ programs, and some raw images, but it cannot save Ghidra annotations or use Hopper-only features. JavaScript/web analysis works fully.

## If it still struggles

Run the checkup:

```powershell
powershell -ExecutionPolicy Bypass -File .\verify.ps1
```

Then check `docs/MOBILE-SETUP.md` or `docs/HOW-TO-USE.md` troubleshooting sections. If REA is the problem, the simplest fix on a very old PC is to skip the extras and use the desktop app alone.
