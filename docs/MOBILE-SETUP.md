# Use OpenCode from your phone (iPhone or Android)

The phone app is a **remote control** for OpenCode running on your Windows PC. It is not a separate copy of the assistant.

- Your sessions, files, API keys, and tools stay on the PC.
- The PC must be **on and running OpenCode** for the phone to work.
- The phone shows your sessions and lets you steer them, including by voice.

Your "host" is simply your own Windows gaming PC — there is no server to rent.

---

## 1. Install the app

### Android (Google Play)

1. On your Android phone, open **Google Play**.
2. Search for **OpenCode**.
3. Check the developer line says **Anomaly Innovations, Inc.** — there are other apps with similar names.
4. Tap **Install**.
5. Official link: https://play.google.com/store/apps/details?id=ai.opencode.mobilecode
   (If you open the link on your PC, Google Play will offer to send it to your phone.)

> Do not sideload an APK from a third-party site. The official app is on Google Play.

### iPhone (TestFlight beta)

The iPhone app is currently a **public beta on TestFlight**, not a normal App Store release.

1. On your iPhone, install the **TestFlight** app from the App Store if you do not already have it.
2. Open this link on your iPhone: https://testflight.apple.com/join/M9eFEE1q
3. Tap **Start Testing** / **Accept** and follow the prompts.
4. Install the **OpenCode** beta when it appears in TestFlight.

---

## 2. Pair the phone with your Windows PC

### Option A — from any network (recommended)

Use this if you want to use the phone away from home.

1. On your **Windows PC**, open a new PowerShell window.
2. Run:

   ```powershell
   opencode pair --remote
   ```

3. It prints a **QR code** and a **one-time link**.
   - They work **once** and expire after **5 minutes**.
4. In the phone app, choose **Scan QR code** and scan the code on the PC screen.
   - If you cannot scan, paste the printed link into the app.
5. If the PC asks **"Expose your server to the internet?"**, agree — that is what `--remote` does (via OpenTunnel).
6. Your PC's recent sessions now appear on your phone.

### Option B — same Wi-Fi only (no internet exposure)

Use this if you only need the phone while it is on your home Wi-Fi.

1. On the PC, run this **once**:

   ```powershell
   opencode service set hostname 0.0.0.0
   ```

2. Then run:

   ```powershell
   opencode pair
   ```

3. Scan the QR code in the app, or paste the printed link.
4. Both devices must be on the **same Wi-Fi**. Guest networks or office networks that block device-to-device traffic will not work.
5. On Android 17, the app may ask for **local network access** — allow it.

> If the QR code contains only `localhost`, the service is bound to the PC itself. Run the `hostname 0.0.0.0` command and pair again.

---

## 3. Things to know

- **The PC must stay on.** Closing PowerShell is fine; the OpenCode background service keeps running. Shutting down or sleeping the PC stops the phone connection.
- **Pairing lasts 30 days.** After that, run the same pairing command again.
- **Changing the PC's password signs out the phone.** You would need to pair again.
- **No API keys go on the phone.** Your NVIDIA/Gemini keys stay in OpenCode on the PC. The official app does not need them.
- **Approvals are real.** If you approve a tool call on your phone, it acts on the files on your PC.

### Safer remote access

Set your own long service password on the PC, and store it somewhere safe:

```powershell
opencode service set password "a-long-secret-of-your-own"
```

Turn remote access off when you do not need it:

```powershell
opencode service set remote false
```

**Never share the QR code, pairing link, or password** — treat them like credentials. Do not post screenshots of them.

---

## 4. No app? Use the phone browser

You can skip installing an app:

1. On the PC, run `opencode pair --remote`.
2. Open the printed link in your phone's browser.
3. Optionally use your browser's **Add to Home Screen** so it behaves like an app.

---

## Troubleshooting

| Problem | Fix |
| --- | --- |
| QR code will not scan | Make sure the PC terminal uses a dark theme (light codes can be hard to read), or paste the link instead. |
| Link does not work | It expires in 5 minutes and works once — run the pairing command again. |
| Phone cannot find the PC on Wi-Fi | Run `opencode service set hostname 0.0.0.0` on the PC, then `opencode pair`. Check both devices are on the same network. |
| Connection stopped after 30 days | Pair again with the same command. |
| Phone shows no sessions | Confirm OpenCode is running on the PC and the PC has not gone to sleep. |
| Cannot find the right Android app | Use the Google Play link above; developer must be Anomaly Innovations, Inc. |
| iPhone app not available | It is a TestFlight public beta — use the TestFlight link above. |
