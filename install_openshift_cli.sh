#!/bin/bash

# Define the version of OpenShift CLI to install
OC_VERSION="latest"

# Download the OpenShift CLI
curl -LO https://mirror.openshift.com/pub/openshift-v4/clients/ocp/${OC_VERSION}/openshift-client-windows.zip

# Extract the zip file
unzip openshift-client-windows.zip -d openshift-client

# Create a bin directory in your home folder if it doesn't exist
mkdir -p ~/bin

# Move the binaries to ~/bin
mv openshift-client/oc.exe ~/bin/oc.exe
mv openshift-client/kubectl.exe ~/bin/kubectl.exe

# Add ~/bin to PATH if not already added
if [[ ":$PATH:" != *":$HOME/bin:"* ]]; then
    echo 'export PATH=$PATH:$HOME/bin' >> ~/.bashrc
    export PATH=$PATH:$HOME/bin
fi

# Verify the installation
oc version
kubectl version --client
