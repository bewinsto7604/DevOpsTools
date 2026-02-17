#!/bin/bash

# Define the version of Helm to install
HELM_VERSION="v3.12.0"

# Detect the operating system
OS=$(uname -s | tr '[:upper:]' '[:lower:]')
ARCH="amd64"

# Set the correct binary for Windows
if [[ "$OS" == "mingw"* || "$OS" == "cygwin"* ]]; then
    OS="windows"
    EXT=".zip"
else
    EXT=".tar.gz"
fi

# Download the Helm binary
curl -LO https://get.helm.sh/helm-${HELM_VERSION}-${OS}-${ARCH}${EXT}

# Extract the binary
if [[ "$EXT" == ".zip" ]]; then
    unzip helm-${HELM_VERSION}-${OS}-${ARCH}${EXT} -d helm-${HELM_VERSION}
else
    tar -xvf helm-${HELM_VERSION}-${OS}-${ARCH}${EXT}
fi

# Locate the helm binary
if [[ "$OS" == "windows" ]]; then
    HELM_BINARY=$(find helm-${HELM_VERSION} -name "helm.exe" 2>/dev/null)
else
    HELM_BINARY=$(find linux-amd64 -name "helm" 2>/dev/null)
fi

# Check if the helm binary exists
if [[ -z "$HELM_BINARY" ]]; then
    echo "Error: Helm binary not found after extraction."
    exit 1
fi

# Move the Helm binary to a directory in your PATH
mkdir -p ~/bin
mv "$HELM_BINARY" ~/bin/

# Add ~/bin to PATH if not already added
if [[ ":$PATH:" != *":$HOME/bin:"* ]]; then
    echo 'export PATH=$PATH:$HOME/bin' >> ~/.bashrc
    export PATH=$PATH:$HOME/bin
fi

# Verify the installation
helm version
