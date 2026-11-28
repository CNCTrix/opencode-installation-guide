# Getting your own API keys (NVIDIA and Gemini)

These keys are **free to create** and belong to **you**. Never share them, paste them into chat, or commit them to Git.

After you get a key, connect it to OpenCode with:

```powershell
opencode auth login <provider> --method key
```

Then start OpenCode (`opencode`) and pick a model with `/models`.

---

## 1. NVIDIA NIM (free prototyping endpoints)

Official links:

- Build site: https://build.nvidia.com/
- API key settings: https://build.nvidia.com/settings/api-keys
- Model catalog: https://build.nvidia.com/models
- Setup documentation: [API key walkthrough](https://build.nvidia.com/settings/api-keys)

### Steps

1. Open https://build.nvidia.com/ in your browser.
2. Click **Sign In**.
   - If you do not have an NVIDIA account, enter your email address and follow the registration steps. Verify your email if asked.
   - Signing in also enrols you in the free NVIDIA Developer Program. No credit card is requested in the documented flow.
3. Create a key in one of two ways:
   - Open any model page (for example from https://build.nvidia.com/models) and click **Get API Key**; or
   - Open your profile → **Settings** → **API Keys** → **Generate API Key**.
4. When the key appears, click **Copy Key**. It usually begins with `nvapi-`.
5. Store it somewhere safe — a password manager is a good choice. Do not put it in a file you might upload.
6. Connect it to OpenCode:

   ```powershell
   opencode auth login nvidia --method key
   ```

   Paste the key when prompted.

7. Choose a model:

   ```powershell
   opencode
   ```

   Then type `/models` and select an `nvidia/...` model.

### Things to know

- The free key is for prototyping, testing, and evaluation — not production use.
- Access is rate-limited (model-specific; NVIDIA does not publish one universal number). Your account page shows your limit.
- The hosted endpoint is OpenAI-compatible: `https://integrate.api.nvidia.com/v1`. OpenCode handles this for you because `nvidia` is already in its catalog.
- If `opencode auth login nvidia --method key` is not offered, run `opencode auth login` without arguments and select NVIDIA from the picker.

---

## 2. Google Gemini (Google AI Studio)

Official links:

- API keys page: https://aistudio.google.com/apikey
- Getting started: https://aistudio.google.com/docs/get-started
- Key documentation: https://ai.google.dev/gemini-api/docs/api-key

### Steps

1. Open https://aistudio.google.com/apikey in your browser.
2. Sign in with the Google account you want to own the key.
3. Accept the Terms of Service if asked.
   - **New users:** AI Studio automatically creates a default Google Cloud project and an API key. You can use that key, or create another.
   - **Already using Google Cloud:** AI Studio does not create a default project. Open **Dashboard → Projects → Import projects**, select your project, and click **Import** before continuing.
4. On the **API Keys** page, click **Create API key**.
5. Name the key, choose the project if prompted, and click **Create key**.
6. Copy the key with the copy icon and store it somewhere safe.
7. Connect it to OpenCode:

   ```powershell
   opencode auth login google --method key
   ```

   Paste the key when prompted.

8. Choose a model:

   ```powershell
   opencode
   ```

   Then type `/models` and select a `google/...` model, for example `google/gemini-3.5-flash-lite`.

### Things to know

- Since May 2026, new AI Studio keys are **auth keys**: bound to a Google Cloud service account and restricted to the Gemini API by default. This is the recommended type.
- Older unrestricted "standard" keys can be rejected by the Gemini API. If an old key fails, create a new one in AI Studio.
- Free-tier models exist with rate limits; paid use requires billing. You do not need billing to start.
- If **Create API key** is greyed out with "You do not have permission to create a key in this project", your account lacks the required permissions in that Google Cloud project. Use a personal project you control, or ask an administrator.
- If `opencode auth login google --method key` is not offered, run `opencode auth login` without arguments and select Google from the picker.

---

## Managing your keys in OpenCode

```powershell
opencode auth list                    # see connected accounts
opencode auth switch google work      # switch the active account for a provider
opencode auth logout google work      # remove a saved account
```

Saved credentials live in OpenCode's local database, not in this repository.

### Optional: environment variables instead of saving a key

If you prefer not to save a key as an OpenCode account, you can give it to the background server through an environment variable:

```powershell
opencode service set env NVIDIA_API_KEY your-key-here
opencode auth list
```

To remove it:

```powershell
opencode service unset env NVIDIA_API_KEY
```

A saved account takes precedence over an environment connection for the same provider.
