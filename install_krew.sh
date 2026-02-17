#!/bin/bash

# Script to install krew, the plugin manager for kubectl

set -e

# Create a temporary directory
TMP_DIR=$(mktemp -d)
cd "$TMP_DIR"

# Detect OS and architecture
OS="$(uname | tr '[:upper:]' '[:lower:]')"
ARCH="$(uname -m | sed -e 's/x86_64/amd64/' -e 's/armv[0-9]*/arm/')"
KREW="krew-${OS}_${ARCH}"

# Ensure jq is installed
if ! command -v jq &> /dev/null; then
  echo "Error: jq is not installed. Please install jq and try again."
  exit 1
fi

# Fetch the latest release dynamically using GitHub API
LATEST_RELEASE_URL="https://api.github.com/repos/kubernetes-sigs/krew/releases/latest"
API_RESPONSE=$(curl -s $LATEST_RELEASE_URL)
DOWNLOAD_URL=$(echo "$API_RESPONSE" | jq -r ".assets[] | select(.name | contains(\"${KREW}.tar.gz\")) | .browser_download_url")

# Debugging: Print the API response if DOWNLOAD_URL is empty
if [ -z "$DOWNLOAD_URL" ]; then
  echo "Error: Failed to fetch the download URL for krew. Please check the API response below:"
  echo "$API_RESPONSE"
  exit 1
fi

# Download and extract krew
curl -fsSLO "$DOWNLOAD_URL"
tar zxvf "${KREW}.tar.gz"

# Install krew
./"${KREW}" install krew

# Add krew to PATH
KREW_ROOT="${KREW_ROOT:-$HOME/.krew}"
export PATH="$KREW_ROOT/bin:$PATH"

# Add PATH to shell configuration file
if [[ "$SHELL" == *"bash"* ]]; then
  echo "export PATH=\"$KREW_ROOT/bin:\$PATH\"" >> ~/.bashrc
elif [[ "$SHELL" == *"zsh"* ]]; then
  echo "export PATH=\"$KREW_ROOT/bin:\$PATH\"" >> ~/.zshrc
fi

# Verify installation
echo "Krew installed successfully. Verifying installation..."
kubectl krew

# Clean up temporary directory
cd ~
rm -rf "$TMP_DIR"

# Notify user
echo "Krew installation complete. Restart your shell or source your shell configuration file to use krew."
