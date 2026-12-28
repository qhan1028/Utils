# Utils

Personal dotfiles, shell setup scripts, and small Python utilities.

## Structure

- `configs/` — Shell (`.zshrc`, `.zprofile`, `.bashrc`, `qhan.zsh-theme`), Vim (`.vimrc`), and sanitized Jupyter (`.jupyter/`) configurations.
- `scripts/` — Helper scripts for syncing dotfiles (`config-apply.sh`, `config-update.sh`) and setting up local dev tools (`install-homebrew.sh`, `install-pyenv.sh`, `install-nvm.sh`, `install-ffmpeg.sh`, `install-rosetta.sh`, `link-icloud-to-homdir.sh`).
- `python/` — Standalone Python snippets:
  - `check-cuda.py` — Inspect CUDA device properties via `ctypes`.
  - `image/histogram.py` — Histogram equalization, histogram specification, and mean matching.
  - `image/Resizer.ipynb` — Image resizing notebook helper.

> **Note on `Timer`:** The `Timer` utility previously duplicated here now lives in its dedicated package: [qhan1028/qhanutils](https://github.com/qhan1028/qhanutils).

## Usage

Apply dotfiles from this repo to `$HOME`:

```bash
./scripts/config-apply.sh zsh|bash|vim|jupyter
```

Sync local dotfiles back into this repo (secrets, password JSON configs, and shell histories are excluded automatically):

```bash
./scripts/config-update.sh zsh|bash|vim|jupyter
```

## Security Notes

- Never commit `~/.jupyter/jupyter_notebook_config.json` (password hashes), shell history files, or employer/internal endpoints.
- `configs/.jupyter/jupyter_notebook_config.py` keeps `c.NotebookApp.terminals_enabled = False` by default.

## License

[MIT](LICENSE)
