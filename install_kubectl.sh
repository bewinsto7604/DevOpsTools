#!/bin/bash

# Script to install kubectl

# Define the version of kubectl to install
KUBECTL_VERSION="latest"

# Download the kubectl binary
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

# Install kubectl
sudo install kubectl /usr/local/bin/kubectl

# Verify the installation
kubectl version --client