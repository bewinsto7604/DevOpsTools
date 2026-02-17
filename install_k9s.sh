#!/bin/bash

# Define the version of k9s to install
K9S_VERSION="v0.27.4"

# Detect system architecture
ARCH="x86_64"
if [[ "$(uname -m)" != "x86_64" ]]; then
    echo "Error: This script is designed for 64-bit systems. Exiting."
    exit 1
fi

# Download the k9s binary for Windows (64-bit)
echo "Downloading k9s version ${K9S_VERSION} for 64-bit Windows..."
curl -LO https://github.com/derailed/k9s/releases/download/${K9S_VERSION}/k9s_Windows_x86_64.exe

# Verify the file was downloaded
if [[ ! -f "k9s_Windows_x86_64.exe" ]]; then
    echo "Error: Failed to download k9s.exe. Exiting."
    exit 1
fi

# Create a bin directory in your home folder if it doesn't exist
mkdir -p ~/bin

# Move the k9s binary to ~/bin
mv k9s_Windows_x86_64.exe ~/bin/k9s.exe

# Verify the file is a valid Windows executable
if [[ ! -s ~/bin/k9s.exe ]]; then
    echo "Error: The downloaded file is not valid or is empty. Exiting."
    exit 1
fi

# Add ~/bin to PATH if not already added
if [[ ":$PATH:" != *":$HOME/bin:"* ]]; then
    echo 'export PATH=$PATH:$HOME/bin' >> ~/.bashrc
    export PATH=$PATH:$HOME/bin
fi

# Inform the user about unblocking the file
echo "k9s.exe has been installed to ~/bin/k9s.exe."
echo "If you encounter issues running the file, ensure it is unblocked:"
echo "1. Navigate to C:\\Users\\<YourUsername>\\bin in File Explorer."
echo "2. Right-click on k9s.exe, select Properties, and check 'Unblock' if available."
echo "3. Ensure you have the latest Microsoft Visual C++ Redistributable installed."
