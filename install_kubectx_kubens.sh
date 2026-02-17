#!/bin/bash

# Install kubectx and kubens
echo "Installing kubectx and kubens..."

# Define the installation directory
INSTALL_DIR="/usr/local/bin"

# Check if /usr/local/bin is writable, otherwise use ~/.local/bin
if [ ! -w "$INSTALL_DIR" ]; then
  echo "/usr/local/bin is not writable. Using ~/.local/bin instead."
  INSTALL_DIR="$HOME/.local/bin"
  mkdir -p "$INSTALL_DIR"
  # Ensure ~/.local/bin is in PATH
  if ! grep -q 'export PATH=$HOME/.local/bin:$PATH' ~/.bashrc; then
    echo 'export PATH=$HOME/.local/bin:$PATH' >> ~/.bashrc
    echo "Added ~/.local/bin to PATH in ~/.bashrc."
  fi
fi

# Download kubectx
echo "Downloading kubectx..."
curl -Lo "$INSTALL_DIR/kubectx" https://github.com/ahmetb/kubectx/releases/latest/download/kubectx
chmod +x "$INSTALL_DIR/kubectx"

# Download kubens
echo "Downloading kubens..."
curl -Lo "$INSTALL_DIR/kubens" https://github.com/ahmetb/kubectx/releases/latest/download/kubens
chmod +x "$INSTALL_DIR/kubens"

# Add aliases to .bashrc
if ! grep -q 'alias kctx="kubectx"' ~/.bashrc; then
  echo 'alias kctx="kubectx"' >> ~/.bashrc
  echo 'alias kns="kubens"' >> ~/.bashrc
  echo "Added aliases for kubectx (kctx) and kubens (kns) to ~/.bashrc."
fi

# Reload .bashrc
echo "Reloading ~/.bashrc..."
source ~/.bashrc

# Verify installation
echo "Verifying installation..."
if command -v kubectx >/dev/null && command -v kubens >/dev/null; then
  echo "kubectx and kubens installed successfully!"
  echo "You can now use 'kubectx' or 'kctx' to switch contexts and 'kubens' or 'kns' to switch namespaces."
else
  echo "Installation failed. Please check your PATH and try again."
fi
