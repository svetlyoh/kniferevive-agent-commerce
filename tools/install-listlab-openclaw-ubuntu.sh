#!/usr/bin/env bash
# KnifeRevive ListLab: run in the logged-in Ubuntu desktop's terminal, as its user.
set -euo pipefail
agent_id=''
while (($#)); do
  case "$1" in
    --agent) [[ $# -ge 2 ]] || { echo 'Missing --agent value.' >&2; exit 2; }; agent_id=$2; shift 2 ;;
    -h|--help) echo 'Usage: bash install-listlab-openclaw-ubuntu.sh --agent main'; exit 0 ;;
    *) echo "Unknown argument: $1" >&2; exit 2 ;;
  esac
done
[[ "$agent_id" =~ ^[a-zA-Z0-9_-]+$ ]] || { echo 'Specify your Telegram agent ID with --agent (for example main or jace).' >&2; exit 2; }
[[ "$(uname -s)" == Linux ]] || { echo 'This installer is for Ubuntu Linux.' >&2; exit 1; }
[[ $EUID -ne 0 ]] || { echo 'Run as your normal desktop user, without sudo before bash.' >&2; exit 1; }
command -v openclaw >/dev/null || { echo 'Install/onboard OpenClaw and connect Telegram first. This installs the ListLab skill, not OpenClaw itself.' >&2; exit 1; }
[[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] || { echo 'Open a terminal inside your logged-in Ubuntu desktop. No visible desktop display is available here.' >&2; exit 1; }
if ! command -v curl >/dev/null || ! command -v git >/dev/null; then
  sudo apt-get update
  sudo apt-get install -y curl git ca-certificates
fi
setup_root="$HOME/.local/share/kniferevive/openclaw-listlab"
mkdir -p "$setup_root"
chmod 700 "$setup_root"
raw_root='https://raw.githubusercontent.com/svetlyoh/kniferevive-agent-commerce/main'
curl --fail --silent --show-error --location "$raw_root/docs/KNIFEREVIVE_OPENCLAW_UBUNTU_FIRST_TIME_SETUP.md" -o "$setup_root/SETUP.md"
cat > "$setup_root/help.sh" <<'HELP'
#!/usr/bin/env bash
guide="$HOME/.local/share/kniferevive/openclaw-listlab/SETUP.md"
if command -v less >/dev/null; then less "$guide"; else cat "$guide"; fi
HELP
chmod 700 "$setup_root/help.sh"
chrome_bin=''
for candidate in google-chrome-stable google-chrome chromium chromium-browser; do
  if command -v "$candidate" >/dev/null; then chrome_bin=$(command -v "$candidate"); break; fi
done
work_dir=$(mktemp -d /tmp/kr-listlab-setup.XXXXXXXX)
if [[ -z "$chrome_bin" ]]; then
  [[ "$(dpkg --print-architecture)" == amd64 ]] || { echo 'Automatic Chrome install requires amd64. Install a supported full Chromium browser for your architecture, then rerun.' >&2; exit 1; }
  curl --fail --silent --show-error --location 'https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb' -o "$work_dir/google-chrome.deb"
  sudo apt-get update
  sudo apt-get install -y "$work_dir/google-chrome.deb"
  chrome_bin=$(command -v google-chrome-stable)
fi
openclaw agents list
git clone --depth 1 --filter=blob:none --sparse 'https://github.com/svetlyoh/kniferevive-agent-commerce.git' "$work_dir/repo"
git -C "$work_dir/repo" sparse-checkout set skills/kniferevive-listlab
if ! openclaw skills install "$work_dir/repo/skills/kniferevive-listlab" --agent "$agent_id" > "$work_dir/skill-install.log" 2>&1; then
  cat "$work_dir/skill-install.log"
  if grep -q 'Skill already exists at' "$work_dir/skill-install.log"; then
    echo 'Keeping the existing skill. Use the guide to review and update it separately if needed.'
    openclaw skills info kniferevive-listlab --agent "$agent_id"
  else
    echo "Skill installation failed. Guide: $setup_root/SETUP.md" >&2
    exit 1
  fi
else
  cat "$work_dir/skill-install.log"
fi
openclaw skills check --agent "$agent_id"
config_path="${OPENCLAW_CONFIG_PATH:-${OPENCLAW_STATE_DIR:-$HOME/.openclaw}/openclaw.json}"
if [[ -f "$config_path" ]]; then
  backup_dir="$setup_root/config-backups/$(date +%Y%m%d-%H%M%S)-$$"
  mkdir -p "$backup_dir"
  chmod 700 "$backup_dir"
  cp -p "$config_path" "$backup_dir/openclaw.json"
  chmod 600 "$backup_dir/openclaw.json"
  echo "Private configuration backup: $backup_dir/openclaw.json"
fi
# A distinct managed profile avoids importing personal browser state.
if ! openclaw config get browser.profiles.kniferevive >/dev/null 2>&1; then
  openclaw browser create-profile --name kniferevive --color '#FFC2A3'
fi
openclaw config set browser.enabled true
openclaw config set browser.profiles.kniferevive.executablePath "$chrome_bin"
openclaw config set browser.profiles.kniferevive.headless false
openclaw browser --browser-profile kniferevive stop
if ! openclaw browser --browser-profile kniferevive start; then
  echo "Visible browser did not start. Check desktop/Gateway environment in $setup_root/SETUP.md. No login has been verified." >&2
  exit 1
fi
openclaw browser --browser-profile kniferevive open 'https://kniferevive.com/my-account/'
printf '\nSign in privately in the Chrome window on this Ubuntu desktop.\n'
printf 'Then send the Telegram setup prompt from the guide. Login is not verified by this installer.\n'
printf 'Reopen these instructions with:\n  bash "%s/help.sh"\n' "$setup_root"
printf 'Temporary installer/source files are retained at: %s\n' "$work_dir"
