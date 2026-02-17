# Corrected Stern binary download URL
STERN_URL="https://github.com/stern/stern/releases/download/v1.33.1/stern_1.33.1_windows_amd64.zip"

# Download Stern binary
curl -L "$STERN_URL" -o stern_windows_amd64.zip

# Extract the binary
unzip stern_windows_amd64.zip -d stern_extracted

# Move the binary to the desired location
mv stern_extracted/stern.exe ~/.local/bin/stern.exe
cp stern_extracted/stern.exe /usr/local/bin/stern

# Clean up
rm -rf stern_windows_amd64.zip stern_extracted

# Validate the binary
if ~/.local/bin/stern.exe --version; then
  echo "Stern installed successfully."
else
  echo "Error: Stern binary is invalid or corrupted."
  exit 1
fi
