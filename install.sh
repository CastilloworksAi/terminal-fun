#!/usr/bin/env bash
# install.sh — set up all terminal-fun effects + the `insta` launcher.
# Tested on Ubuntu/Debian. Other distros: install the equivalent packages
# with your package manager, then run the "insta launcher" section below.
set -euo pipefail

echo "==> Installing terminal-fun effects (Ubuntu/Debian)…"

if ! command -v apt-get >/dev/null 2>&1; then
  echo "This installer targets apt-based distros. Install these tools with your"
  echo "package manager, then copy ./insta to /usr/local/bin:"
  echo "  sl hollywood nyancat bb libaa-bin cmatrix cbonsai pipes-sh tty-clock figlet toilet caca-utils"
  echo "  plus no-more-secrets (nms) and asciiquarium from source."
  exit 1
fi

sudo apt-get update -qq
sudo apt-get install -y \
  sl hollywood nyancat bb libaa-bin cmatrix cbonsai pipes-sh tty-clock \
  figlet toilet caca-utils \
  libncurses-dev cpanminus libcurses-perl git wget

# --- no-more-secrets (nms + sneakers): build from source ---
if ! command -v nms >/dev/null 2>&1; then
  echo "==> Building no-more-secrets (nms)…"
  tmp="$(mktemp -d)"
  git clone -q https://github.com/bartobri/no-more-secrets.git "$tmp/nms"
  ( cd "$tmp/nms" && make all-ncurses >/dev/null && sudo make install >/dev/null \
      && sudo cp bin/sneakers /usr/local/bin/ 2>/dev/null || true )
  rm -rf "$tmp"
fi

# --- asciiquarium (perl) ---
if ! command -v asciiquarium >/dev/null 2>&1; then
  echo "==> Installing asciiquarium…"
  sudo cpanm --notest Term::Animation >/dev/null
  sudo wget -qO /usr/local/bin/asciiquarium \
    https://raw.githubusercontent.com/cmatsuoka/asciiquarium/master/asciiquarium
  sudo chmod +x /usr/local/bin/asciiquarium
fi

# --- the insta launcher ---
echo "==> Installing the insta launcher…"
sudo cp "$(dirname "$0")/insta" /usr/local/bin/insta
sudo chmod +x /usr/local/bin/insta

echo
echo "✅ Done. Try it:"
echo "     insta        # random ambient effect for 15s"
echo "     insta 20     # run for 20s"
echo "     insta -l     # list installed effects"
