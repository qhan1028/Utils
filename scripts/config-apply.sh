#!/usr/bin/env bash
set -euo pipefail

REPO_SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_CONFIG_DIR="${REPO_SCRIPT_DIR}/../configs"
HOME_DIR="${HOME}"

case "${1:-}" in

  zsh)
    if [[ ! -d "${ZSH:-${HOME_DIR}/.oh-my-zsh}" ]]; then
      # install oh-my-zsh
      sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

      # install zsh-autosuggestions
      # git clone https://github.com/zsh-users/zsh-autosuggestions "${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
    fi

    CONFIG_NAME=".zshrc"
    echo "Copy: $(cp -v "${REPO_CONFIG_DIR}/${CONFIG_NAME}" "${HOME_DIR}/${CONFIG_NAME}")"

    PROFILE_NAME=".zprofile"
    echo "Copy: $(cp -v "${REPO_CONFIG_DIR}/${PROFILE_NAME}" "${HOME_DIR}/${PROFILE_NAME}")"

    THEME_NAME="qhan.zsh-theme"
    LOCAL_THEME_PATH="${HOME_DIR}/.oh-my-zsh/custom/themes/${THEME_NAME}"
    echo "Copy: $(cp -v "${REPO_CONFIG_DIR}/${THEME_NAME}" "${LOCAL_THEME_PATH}")"
    ;;

  bash)
    CONFIG_NAME=".bashrc"
    echo "Copy: $(cp -v "${REPO_CONFIG_DIR}/${CONFIG_NAME}" "${HOME_DIR}/${CONFIG_NAME}")"
    ;;

  vim)
    CONFIG_NAME=".vimrc"
    echo "Copy: $(cp -v "${REPO_CONFIG_DIR}/${CONFIG_NAME}" "${HOME_DIR}/${CONFIG_NAME}")"
    ;;

  jupyter)
    CONFIG_NAME=".jupyter"
    echo "Copy:"
    cp -rv "${REPO_CONFIG_DIR}/${CONFIG_NAME}" "${HOME_DIR}/"
    ;;

  *)
    echo "Usage: ${0} zsh|bash|vim|jupyter"
    exit 1
    ;;

esac

echo "Done."
