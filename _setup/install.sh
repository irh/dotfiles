#!/bin/zsh

if [[ "$OSTYPE" == "darwin"* ]]; then
  if ! command -v brew &> /dev/null
  then
    echo "homebrew isn't available, exiting"
    exit 1
  fi

  brew bundle --verbose --file _homebrew/Brewfile

  # Link lldb-vscode, don't link the rest of LLVM
  ln -s $(brew --prefix)/opt/llvm/bin/lldb-vscode $(brew --prefix)/bin/
fi

if [[ "$OSTYPE" == "linux"* ]]; then
  _apt/install.sh
fi

_setup/stow.sh

_setup/rust-setup.sh

_setup/node-setup.sh
_setup/uv-setup.sh

# julia _julia/packages.jl
# _setup/neovim-setup.sh

_setup/tmux-setup.sh

if [[ "$OSTYPE" == "darwin"* ]]; then
  stow Library
  _setup/setup-mac-preferences.sh || exit 1

  brew bundle --verbose --file _homebrew/Brewfile-casks
fi
