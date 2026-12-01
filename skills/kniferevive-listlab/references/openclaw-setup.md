# Ubuntu OpenClaw: install, sign in and list

## Installation

This is a portable instruction skill, not an OpenClaw agent runtime or a WordPress plugin. OpenClaw must already be installed. It needs authorized browser control with native file uploads, local access to supplied media, and web search for missing model specifications. Inspect the installed tool capabilities instead of inventing command names. A remote Gateway/browser needs the files on its own allowed upload filesystem; a Windows path is not an Ubuntu upload path.

Install from the public repository with Git and the OpenClaw local-directory installer:

```bash
skill_src=$(mktemp -d)
git clone --depth 1 --filter=blob:none --sparse https://github.com/svetlyoh/kniferevive-agent-commerce.git "$skill_src/repo" &&
git -C "$skill_src/repo" sparse-checkout set skills/kniferevive-listlab &&
openclaw skills install "$skill_src/repo/skills/kniferevive-listlab" &&
openclaw skills check
```

This targets the selected agent workspace. On older OpenClaw versions without local-directory install, copy the skill directory into that agent's actual workspace `skills/` directory (default `~/.openclaw/workspace/skills/`) and start a new conversation. Do not overwrite a modified installation blindly; compare or back it up. Installation never collects passwords or signs in automatically. Start the setup conversation below afterward.

Official references: https://docs.openclaw.ai/cli/skills and https://docs.openclaw.ai/tools/skills . Local Git installs require SKILL.md at the supplied directory root, so do not install the repository root as a skill.

## First-use login and storage

1. Ask whether the user already has a signed-in seller browser profile. Reuse it if authorized; verify the seller/store identity in ListLab before writing.
2. Otherwise open `https://kniferevive.com/my-account/` in the authorized browser. Ask the user to sign in there with their seller account and complete any passkey/MFA challenge. Do not request passwords, one-time codes or passkey output in the conversation.
3. The user authorizes retaining authentication for future listing tasks. Use a dedicated persistent browser profile under the agent's private runtime state, outside the repository and ordinary synced workspace. Restrict the profile directory to its OS owner (0700 where supported). Browser state is sensitive and may contain session cookies; never export it to chat or GitHub. Retention is subject to site session expiry.
4. If the user also wants the password saved, use the host's configured encrypted credential manager, with the user entering it through its secure UI or non-echoing local secret prompt. Check that a real encrypted backend is available/unlocked; an environment variable or a chmod-600 text file is not an encrypted vault. A headless Ubuntu host may have no keyring. If absent, retain only the normal browser session and explain that password storage needs a credential-manager setup; do not silently fall back to plaintext or install/configure a vault without authorization.
5. Store only a credential reference and profile identifier in private task configuration. Do not read vault secrets into model context, command arguments, shell history, screenshots or logs. Let supported browser/credential tooling fill the login form. Reauthentication must use the same normal flow; do not disable MFA, extend site sessions or extract unrelated saved credentials.

If no usable interactive browser/login tool exists, report that concrete prerequisite and save the work plan. This skill does not supply missing browser software, a password manager or unrestricted API credentials. Sign-out/revocation remains available through the normal account/browser controls.

## First conversation

> Use the kniferevive-listlab skill. Set up my seller login and remember the private browser session. If an encrypted credential manager is configured, help me store the login there. I will provide photos, videos and exact prices. Create website drafts unless I ask you to publish.

## Listing input and behavior

Accept attachments or readable local paths plus the price and optional product ID. Map every file to its item before upload; ask only if that mapping is ambiguous. Use the exact supplied regular price in the store currency. Do not apply import markup, a sale or an estimated market price to it. Fill title, category and supported attributes from item evidence; research missing model specifications online. Choose a compatible saved shipping policy using category, package evidence and seller preferences. Ask grouped questions only for remaining material facts or choices. Preserve existing unrelated edits. Save to ListLab and read back photos, video, price, attributes and policies.

Example:

> Create a draft from these photos and this video. Price $29.99. Choose the category, fill supported attributes, research missing specs and select suitable saved shipping and return policies. Ask me for any facts only I can confirm. Give me the saved draft link.

The skill installs on Ubuntu but has not been exercised in your specific OpenClaw runtime. First verify authenticated read access and native file upload support before claiming operational setup succeeded.
