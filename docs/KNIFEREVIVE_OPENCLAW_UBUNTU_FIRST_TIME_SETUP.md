# KnifeRevive ListLab on Ubuntu OpenClaw — first-time setup and future commands

Updated: December 2, 2026. Examples use agent ID `main`; Jace's ID is `jace`.

## What this sets up

An existing OpenClaw agent can receive your item photos/videos and exact prices through Telegram, use a private Chrome session on Ubuntu, and create/edit native KnifeRevive ListLab drafts. It can research exact-model attributes and choose a suitable existing shipping policy. It asks you for seller-only facts that cannot be established from photos/specifications.

The installer installs Chrome if absent, installs the public ListLab skill for a specific agent, creates/reuses a managed browser profile named `kniferevive`, requests a visible browser, and opens the website login. It does not collect passwords, verify your login automatically, publish listings, configure Telegram, change Tailscale or install the OpenClaw runtime.

**Terminal commands and Telegram instructions are separate throughout this document. Paste only Bash code blocks into Ubuntu Terminal. Send the labelled Telegram messages to your bot.**

## Requirements

- OpenClaw is already installed/onboarded on the Ubuntu host and its Gateway is running. Telegram is connected to the agent you intend to use. This guide does not create a bot or configure its token.
- Run as the logged-in Ubuntu desktop user, not root, from a terminal opened inside that desktop. An X11 or Wayland desktop must be visible to you directly or through your existing private remote-desktop connection.
- Full Chrome/Chromium is required for visible login. Firefox and headless-shell alone do not satisfy this workflow. Automatic Google Chrome installation below supports Ubuntu amd64; another architecture needs a compatible full Chromium browser installed separately.
- You may need your Ubuntu sudo password for package installation. Enter it only in the local terminal prompt. Never send it to Telegram.
- Use the intended local Gateway configuration. A remote Gateway/browser setup has a different host/filesystem and needs its own routing. A skill cannot grant missing browser tools or lift sandbox permissions.
- Save unfinished work before rerunning: setup stops/restarts the named managed browser while preserving its profile data.

## 1. Identify the Telegram agent

Run in Ubuntu Terminal:

```bash
openclaw --version
openclaw agents list
openclaw agents bindings
```

Use the actual ID associated with your Telegram bot/chat. `main` and `jace` are distinct IDs with distinct workspaces. Installing for main does not install for Jace. If your version lacks the bindings subcommand, inspect `openclaw agents --help` or ask the working Telegram agent which configured agent owns the chat. Do not guess a different agent just because its name is familiar.

## 2. First-time setup command — Ubuntu Terminal

Public skill: https://github.com/svetlyoh/kniferevive-agent-commerce/tree/main/skills/kniferevive-listlab

Installer source, available to inspect before executing:
https://github.com/svetlyoh/kniferevive-agent-commerce/blob/main/tools/install-listlab-openclaw-ubuntu.sh

Run this block for **main**. Change only the final `main` if your Telegram agent has a different ID:

```bash
setup_script=$(mktemp /tmp/kr-listlab-install.XXXXXX.sh) &&
curl --fail --silent --show-error --location \
  https://raw.githubusercontent.com/svetlyoh/kniferevive-agent-commerce/main/tools/install-listlab-openclaw-ubuntu.sh \
  -o "$setup_script" &&
bash "$setup_script" --agent main
```

If curl is missing, install it first, then rerun the block:

```bash
sudo apt-get update
sudo apt-get install -y curl ca-certificates
```

The installer downloads the current repository skill and preserves an existing installation instead of overwriting local changes. A skill marked ready only confirms its declared prerequisites; it is not proof that the agent can sign in, upload media or publish.

The script saves a local guide and lookup helper here:

```text
~/.local/share/kniferevive/openclaw-listlab/SETUP.md
~/.local/share/kniferevive/openclaw-listlab/help.sh
```

It backs up an existing standard OpenClaw configuration privately before browser changes. It uses native profile creation to allocate the profile's browser port, rather than hard-coding an exposed port. It does not set no-sandbox, import browser cookies, export passwords or change Tailscale/Gmail routes.

## 3. Sign in privately in the Chrome window

The visible window opens on the **Ubuntu desktop**, not inside Telegram and not automatically on another laptop. Open:

https://kniferevive.com/my-account/

Enter your seller login and complete any passkey/MFA challenge yourself. A passkey on another device may require choosing the website/browser's offered phone or security-key option. If password login is offered, it can be used directly in this window. Do not repeatedly reset passkeys to repair a browser configuration problem.

The managed profile normally retains the website session. It does not make the session permanent or bypass later reauthentication. Retain the same profile; do not run reset-profile or delete its browser data.

## 4. First setup message — send in Telegram

Copy the text below into the bot chat. This is not a shell command:

> Use the kniferevive-listlab skill installed for this agent. Read its SKILL.md and Ubuntu setup reference. I ran the Ubuntu installer, which created the local managed browser profile `kniferevive` and opened https://kniferevive.com/my-account/. Use browser profile `kniferevive` on this Ubuntu host. Tell me when the visible window is available so I can sign in privately. After I say I am signed in, verify my seller/store identity and access to https://kniferevive.com/my-account/listlab/. Retain this private browser profile for future listing tasks. Do not request passwords, verification codes or passkey output in Telegram. Keep Tailscale, Gmail and other browser profiles unchanged. Report missing tools or permissions precisely; do not claim readiness based solely on skill installation. Do not create or publish a listing during login setup.

After completing sign-in, send this separate Telegram message:

> I am signed in. Verify my seller/store identity and ListLab access using browser profile `kniferevive` on this Ubuntu host. Confirm which account is signed in. Do not change listings yet.

If the agent cannot use the browser despite the CLI opening it, inspect its actual browser tool, host/node selection and sandbox permissions. Do not disable sandboxing globally. The current OpenClaw documentation describes host-browser access as a separate setting; use it only with the owner's intended scope.

## 5. Normal listing request — send in Telegram with attachments

Send the original photos and video for one item together with a message such as:

> Use kniferevive-listlab and my signed-in `kniferevive` browser profile. Create one website draft from these photos and this video. My exact price is $29.99. Choose the correct category, write an accurate title and description, fill supported attributes and research missing model specifications. Choose a compatible saved shipping policy using the category and package evidence. Preserve my existing return-policy preference; ask if a material choice remains. Ask grouped questions for condition, tests, included items or other facts only I can confirm. Upload the original photos and the video through their separate native ListLab controls. Save and read back the same website draft, then send me its ID and editor link. Do not publish until I request it.

For an existing item, include its exact product ID and requested changes:

> Edit saved listing #1234. Set the regular price to $35.00 and add the attached photos/video. Preserve the existing inventory, unrelated fields and photos. Resolve current-versus-prior draft conflicts by reading the latest website draft before saving. Confirm what persisted and send its editor link.

For several items, label each group and price explicitly. Telegram attachments may need downloading to the agent/browser's permitted upload directory. The agent must confirm every file-to-item mapping; previews or compressed copies must not be described as original-resolution files. Missing video-hosting support does not justify an unrequested upload to another platform.

## 6. Reopen Chrome later — Ubuntu Terminal

Do not reinstall the skill just to sign in again:

```bash
openclaw browser --browser-profile kniferevive start
openclaw browser --browser-profile kniferevive open https://kniferevive.com/my-account/
```

Then tell Telegram: “Use my existing kniferevive browser profile and verify my seller session.” If the session expired, complete login in that same window.

## 7. Find these commands again

After setup, this exact command opens the saved local guide:

```bash
bash "$HOME/.local/share/kniferevive/openclaw-listlab/help.sh"
```

Or read/search it directly:

```bash
less "$HOME/.local/share/kniferevive/openclaw-listlab/SETUP.md"
grep -n -A 14 'First-time setup command' "$HOME/.local/share/kniferevive/openclaw-listlab/SETUP.md"
```

If you forgot where you saved the guide:

```bash
find "$HOME/.local/share/kniferevive" -type f -name SETUP.md -print
```

To retrieve the latest guide from GitHub on any machine with curl:

```bash
curl --fail --silent --show-error --location \
  https://raw.githubusercontent.com/svetlyoh/kniferevive-agent-commerce/main/docs/KNIFEREVIVE_OPENCLAW_UBUNTU_FIRST_TIME_SETUP.md \
  -o /tmp/KNIFEREVIVE_OPENCLAW_SETUP.md &&
less /tmp/KNIFEREVIVE_OPENCLAW_SETUP.md
```

You can also ask Telegram: “Read ~/.local/share/kniferevive/openclaw-listlab/SETUP.md and show me the browser reopen command and the standard listing prompt. Do not run installation or reset the browser.”

## Manual installation commands if you prefer separate steps

Run these only in Ubuntu Terminal. For a fresh Ubuntu amd64 desktop without Chrome:

```bash
sudo apt-get update
sudo apt-get install -y curl git ca-certificates
chrome_deb=$(mktemp /tmp/kr-google-chrome.XXXXXX.deb)
curl --fail --silent --show-error --location \
  https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
  -o "$chrome_deb"
sudo apt-get install -y "$chrome_deb"
google-chrome-stable --version
```

Install the skill for main:

```bash
skill_src=$(mktemp -d)
git clone --depth 1 --filter=blob:none --sparse \
  https://github.com/svetlyoh/kniferevive-agent-commerce.git "$skill_src/repo" &&
git -C "$skill_src/repo" sparse-checkout set skills/kniferevive-listlab &&
openclaw skills install "$skill_src/repo/skills/kniferevive-listlab" --agent main &&
openclaw skills check --agent main
```

Create the named browser profile once; skip creation if it already exists:

```bash
openclaw browser profiles
openclaw browser create-profile --name kniferevive --color '#FFC2A3'
openclaw config set browser.enabled true
openclaw config set browser.profiles.kniferevive.executablePath /usr/bin/google-chrome-stable
openclaw config set browser.profiles.kniferevive.headless false
openclaw browser --browser-profile kniferevive stop
openclaw browser --browser-profile kniferevive start
openclaw browser --browser-profile kniferevive open https://kniferevive.com/my-account/
```

## Troubleshooting

| Symptom | Meaning and next action |
|---|---|
| Multiple agents configured; pass --agent | Specify the Telegram agent ID on install/info/check, e.g. `--agent main`. A browser profile name is not an agent ID. |
| Skill already exists | It is already installed for that workspace. Run `openclaw skills info kniferevive-listlab --agent main` and `openclaw skills check --agent main`; start a fresh bot conversation if discovery is stale. Do not force-replace customized files without backing up the actual installed directory. |
| Read / For / Use / If: command not found | Telegram instructions were pasted into Bash. Installation has not necessarily been undone. Use only the Bash blocks in Terminal, and send the English setup/listing request in Telegram. |
| No visible Chrome window | Check that you are looking at the Ubuntu desktop hosting the browser, and that the named profile is headed. A normal personal Chrome window is a different session. |
| Missing X server, DISPLAY or desktop access | Open Ubuntu Terminal inside the logged-in desktop and run `printf 'DISPLAY=%s\\nWAYLAND_DISPLAY=%s\\n' "$DISPLAY" "${WAYLAND_DISPLAY:-}"`. A Gateway started without desktop access may need its service environment corrected, not a new Tailscale route. |
| Gateway cannot see the desktop environment | First inspect the launch/service setup. For a systemd user service, from the actual desktop terminal you can import the specific display variables with `systemctl --user import-environment DISPLAY XAUTHORITY WAYLAND_DISPLAY XDG_RUNTIME_DIR` (import only variables present in that desktop). Restarting the Gateway with `openclaw gateway restart` briefly interrupts the agent; save work first. Then retry the named browser. Do not print the entire service environment or guess another user's display/auth file. |
| Browser still opens headless | Check for `OPENCLAW_BROWSER_HEADLESS=1` in the Gateway's launch configuration; it overrides profile settings. Change only that specific override to `0`/remove it in the actual launch configuration, preserving other variables, then restart as appropriate. A variable set only in your terminal does not necessarily change an already-running Gateway service. |
| Snap Chromium cannot launch | Ubuntu's Chromium package can be a Snap wrapper. Prefer the official full Google Chrome package on amd64; inspect the precise browser error instead of automatically disabling the browser sandbox. |
| Passkey cancelled / unavailable | That profile/device lacks a usable credential or the prompt was cancelled. Complete the offered phone/YubiKey flow in the visible browser or use password login if the site offers it. Do not send codes or YubiKey output in Telegram. |
| Agent asks for computer.act/node pairing | A local visible managed browser may be sufficient. Ask it to use profile `kniferevive` on the local host first. Full computer control, Chrome extension pairing and Tailscale changes are not requirements for this local path. |
| Skill ready but agent cannot upload | Skill discovery does not grant browser tools, file access or upload capability. Ask for the exact missing capability; retain the draft plan rather than pretending the listing saved. |
| Telegram bot is connected to a different agent | Use `openclaw agents list` / bindings and install for the actual owner. This installer does not change chat routing. |
| Existing /gmail-pubsub Funnel route | Leave it intact. Local browser login uses no new Serve/Funnel route. Do not globally reset or disable Funnel as an incidental listing setup step. |

For diagnosis you may run `openclaw browser --browser-profile kniferevive status` and `openclaw browser --browser-profile kniferevive tabs`. Tabs/status can reveal account URLs; do not post secret/token-bearing URLs into a public issue or repository.

## Login storage and completion criteria

The persistent browser session is retained privately by OpenClaw's managed profile, under the operating-system user's access controls. Password storage is separate: use an encrypted credential manager only if available and explicitly requested, with private entry. Do not store passwords in SKILL.md, plain-text chat memory, shell history or GitHub. Never run reset-profile merely to reopen a window.

Setup is complete only when you personally finish login, the agent verifies the correct seller/store identity and ListLab access, and the agent can use native photo/video upload controls. Native save/readback of a requested draft is the first operational listing check. Publication remains a separate user instruction. No installer can bypass a required passkey, OTP, hosting restriction or session expiry.

## Versions, validation and official references

This workflow was assembled from the successful Ubuntu desktop login in this chat and current official CLI documentation. The user reported OpenClaw 2026.11.6. The reusable installer is newly authored; Bash syntax and mocked control-flow checks can be run locally, but a full clean-Ubuntu installation was not executed from the Windows authoring host. Future OpenClaw versions may change flags or profile schemas. Read `openclaw skills --help`, `openclaw browser --help` and the exact error before changing configuration.

- Skills install, agent selection, check/info and existing-file behavior: https://docs.openclaw.ai/cli/skills
- Visible login, persistent profile, environment overrides and host permissions: https://docs.openclaw.ai/tools/browser-login
- Browser profile create/select commands: https://docs.openclaw.ai/cli/browser
- Ubuntu browser troubleshooting and official Chrome package: https://docs.openclaw.ai/tools/browser-linux-troubleshooting
- Browser configuration: https://docs.openclaw.ai/tools/browser/configuration

Keep the same OS user, OpenClaw configuration and named browser profile for future listing sessions. Do not copy the browser profile or credentials into the public skill repository.
