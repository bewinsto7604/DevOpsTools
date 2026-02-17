#!/bin/bash

# Download the Minikube binary for Windows
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-windows-amd64.exe

# Create a bin directory in your home folder if it doesn't exist
mkdir -p ~/bin

# Move the Minikube binary to ~/bin and rename it to minikube.exe
mv minikube-windows-amd64.exe ~/bin/minikube.exe

# Add ~/bin to PATH if not already added
if [[ ":$PATH:" != *":$HOME/bin:"* ]]; then
    echo 'export PATH=$PATH:$HOME/bin' >> ~/.bashrc
    export PATH=$PATH:$HOME/bin
fi

# Verify the installation
minikube version

# Start Minikube
minikube start

# Check Minikube status
minikube status
