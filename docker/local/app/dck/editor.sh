#!/usr/bin/env bash
#
# images/common/editor.sh — the editor layer of every base image: deepworkplan-vim
# installed for the dev user by its official installer, in container mode.
#
#   editor.sh            (run as root during `docker build`, from /tmp/dck-editor:
#                         this script and versions.env, copied for this layer only)
#
# The installer is the project's hosted one (vim.deepworkplan.com serves the same
# file as the release asset); it is fetched from the versioned release asset,
# checked against the SHA-256 pinned in versions.env, and only then run — never
# piped into a shell, as the installer's own help recommends for images:
#   bash install.sh --version X.Y.Z --skip-packages --strict
# --skip-packages: the system packages it needs are installed by install.sh.
# --strict: the build fails if the installed editor does not pass its own headless
# self-check. The editor has no plugins, so there is nothing else to bootstrap.
# --nvim is not used: the image already provides the pinned, checksum-verified
# Neovim at /usr/local/bin/nvim for every user (install.sh); --nvim would put a
# second copy in the dev user's ~/.local/bin, which non-login SSH sessions and
# `docker exec` do not have on PATH.
# The installed configuration must resolve to the pinned commit (docs/SECURITY.md).
set -euo pipefail

BUILD_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=images/versions.env
. "$BUILD_DIR/versions.env"
DEV_USER=dev
home="/home/$DEV_USER"

# fetch <url> <sha256> <dest> — download to a file and verify, or fail the build.
fetch() {
  curl --proto '=https' --tlsv1.2 -fsSL --retry 3 -o "$3" "$1"
  echo "$2  $3" | sha256sum -c - >/dev/null || { echo "checksum mismatch for $1" >&2; exit 1; }
}

# Everything the install leaves in a temp dir lands under /tmp/dck-editor, removed below.
installer=/tmp/dck-editor/install.sh
install -d -o "$DEV_USER" -g "$DEV_USER" /tmp/dck-editor/tmp
fetch "https://github.com/DailybotHQ/deepworkplan-vim/releases/download/${DWP_VIM_TAG}/install.sh" \
  "$DWP_VIM_INSTALLER_SHA256" "$installer"
chmod 0644 "$installer"

# install_with_retry <attempts> <command...> — run the installer; when its clone of the
# release failed (the one step that depends on the network), run it again after a
# growing pause (DCK_EDITOR_RETRY_DELAY seconds × the attempt), up to <attempts> runs.
# A rerun is safe: git removes the directory of a clone that failed. Any other failure
# (a checksum, a refusal, a failed self-check) fails at once; the last clone failure
# fails the build, loudly.
install_with_retry() {
  local max="$1" n=1 rc err
  shift
  err="$(mktemp "${TMPDIR:-/tmp}/dck-editor-err.XXXXXX")"
  while :; do
    rc=0
    "$@" 2>"$err" || rc=$?
    cat "$err" >&2
    [ "$rc" -eq 0 ] && { rm -f "$err"; return 0; }
    if ! grep -qE -- 'clone from .* failed' "$err"; then
      rm -f "$err"
      echo "deepworkplan-vim ${DWP_VIM_TAG}: the installer failed (rc=$rc); not a clone problem, not retried" >&2
      return "$rc"
    fi
    if [ "$n" -ge "$max" ]; then
      rm -f "$err"
      echo "deepworkplan-vim ${DWP_VIM_TAG}: the clone still failed after $max attempts (rc=$rc) — failing the build" >&2
      return "$rc"
    fi
    echo "deepworkplan-vim ${DWP_VIM_TAG}: clone attempt $n/$max failed; retrying in $((${DCK_EDITOR_RETRY_DELAY:-15} * n))s" >&2
    sleep "$((${DCK_EDITOR_RETRY_DELAY:-15} * n))"
    n=$((n + 1))
  done
}

# As the dev user, with a clean environment (no build-time variable leaks in).
install_with_retry 3 runuser -u "$DEV_USER" -- env -i \
  HOME="$home" USER="$DEV_USER" LOGNAME="$DEV_USER" SHELL=/bin/bash LANG=en_US.UTF-8 \
  PATH=/usr/local/bin:/usr/bin:/bin TMPDIR=/tmp/dck-editor/tmp \
  bash "$installer" --version "${DWP_VIM_TAG#v}" --skip-packages --strict

got="$(git -C "$home/.config/nvim" rev-parse HEAD)"
[ "$got" = "$DWP_VIM_COMMIT" ] || { echo "deepworkplan-vim ${DWP_VIM_TAG} resolved to $got, expected $DWP_VIM_COMMIT" >&2; exit 1; }
nvim --version >/dev/null
# The installer and its temp dir: nothing the editor needs at run time.
rm -rf /tmp/dck-editor
