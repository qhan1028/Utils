#!/usr/bin/env bash
set -euo pipefail

REPO_SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_CONFIG_DIR="${REPO_SCRIPT_DIR}/../configs"
HOME_DIR="${HOME}"

# Files and patterns that must never be copied into this public repository:
# - Jupyter password/token configs (jupyter_notebook_config.json, jupyter_server_config.json, *_config.json)
# - Shell histories (.zsh_history, .bash_history)
# - Credentials, keys, secrets, runtime cookies/signatures
SECRET_EXCLUDES=(
  "jupyter_notebook_config.json"
  "jupyter_server_config.json"
  "*_config.json"
  "*.key"
  "*.pem"
  "*secret*"
  "*credential*"
  "*credentials*"
  "*token*"
  ".zsh_history"
  ".bash_history"
  "nbsignatures.db"
  "notebook_secret"
  "runtime"
  "lab/workspaces"
)

copy_if_safe() {
  local src="$1"
  local dst="$2"
  local base
  base="$(basename "${src}")"

  for pat in "${SECRET_EXCLUDES[@]}"; do
    # shellcheck disable=SC2053
    if [[ "${base}" == ${pat} ]]; then
      echo "Skipping sensitive file: ${src}" >&2
      return 0
    fi
  done

  if [[ -e "${src}" ]]; then
    echo "Copy: $(cp -v "${src}" "${dst}")"
  fi
}

case "${1:-}" in

  zsh)
    CONFIG_NAME=".zshrc"
    copy_if_safe "${HOME_DIR}/${CONFIG_NAME}" "${REPO_CONFIG_DIR}/${CONFIG_NAME}"

    PROFILE_NAME=".zprofile"
    copy_if_safe "${HOME_DIR}/${PROFILE_NAME}" "${REPO_CONFIG_DIR}/${PROFILE_NAME}"

    THEME_NAME="qhan.zsh-theme"
    LOCAL_THEME_PATH="${HOME_DIR}/.oh-my-zsh/custom/themes/${THEME_NAME}"
    copy_if_safe "${LOCAL_THEME_PATH}" "${REPO_CONFIG_DIR}/${THEME_NAME}"
    ;;

  bash)
    CONFIG_NAME=".bashrc"
    copy_if_safe "${HOME_DIR}/${CONFIG_NAME}" "${REPO_CONFIG_DIR}/${CONFIG_NAME}"
    ;;

  vim)
    CONFIG_NAME=".vimrc"
    copy_if_safe "${HOME_DIR}/${CONFIG_NAME}" "${REPO_CONFIG_DIR}/${CONFIG_NAME}"
    ;;

  jupyter)
    LOCAL_CONFIG_DIR="${HOME_DIR}/.jupyter"
    TARGET_CONFIG_DIR="${REPO_CONFIG_DIR}/.jupyter"
    if [[ -d "${LOCAL_CONFIG_DIR}" ]]; then
      mkdir -p "${TARGET_CONFIG_DIR}"
      echo "Copy (excluding secrets/password JSON configs):"
      if command -v rsync >/dev/null 2>&1; then
        RSYNC_ARGS=(-av)
        for pat in "${SECRET_EXCLUDES[@]}"; do
          RSYNC_ARGS+=(--exclude="${pat}")
        done
        rsync "${RSYNC_ARGS[@]}" "${LOCAL_CONFIG_DIR}/" "${TARGET_CONFIG_DIR}/"
      else
        # Fallback when rsync is unavailable: only copy known safe config files
        copy_if_safe "${LOCAL_CONFIG_DIR}/jupyter_notebook_config.py" "${TARGET_CONFIG_DIR}/jupyter_notebook_config.py"
        if [[ -d "${LOCAL_CONFIG_DIR}/nbconfig" ]]; then
          mkdir -p "${TARGET_CONFIG_DIR}/nbconfig"
          copy_if_safe "${LOCAL_CONFIG_DIR}/nbconfig/edit.json" "${TARGET_CONFIG_DIR}/nbconfig/edit.json"
          copy_if_safe "${LOCAL_CONFIG_DIR}/nbconfig/notebook.json" "${TARGET_CONFIG_DIR}/nbconfig/notebook.json"
        fi
      fi
    fi
    ;;

  *)
    echo "Usage: ${0} zsh|bash|vim|jupyter"
    exit 1
    ;;

esac

echo "Done."
