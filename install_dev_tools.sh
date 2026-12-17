#!/usr/bin/env bash

# Install development tools (language servers, debuggers, etc.)

# Source shared utilities
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo "Requires sudo privileges for installing some development tools"
source "$SCRIPT_DIR/utils.sh"

if [ -z "$XDG_CONFIG_HOME" ] || [ -z "$XDG_DATA_HOME" ]; then
	echo "XDG_CONFIG_HOME and/or XDG_DATA_HOME not set."
	exit 1
fi

# Go tools
echo "[$(date '+%H:%M:%S')] ==> Installing Go tools..."
run_async "install gopls" go install golang.org/x/tools/gopls@latest

# Build Neovim from source
echo "[$(date '+%H:%M:%S')] ==> Cloning Neovim repository..."
run_async "clone neovim" git_clone --depth 1 https://github.com/neovim/neovim.git "$XDG_DATA_HOME/neovim"
wait_all

echo "[$(date '+%H:%M:%S')] ==> Building Neovim from source..."
cd "$XDG_DATA_HOME/neovim" || exit 1
make CMAKE_BUILD_TYPE=RelWithDebInfo
sudo make install
cd "$DOTFILES_DIR"
sudo rm -rf "$XDG_DATA_HOME/neovim"

echo ""
echo "[$(date '+%H:%M:%S')] ==> Development tools installation complete!"
