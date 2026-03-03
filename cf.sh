#!/bin/bash

set -e  # Exit immediately if a command fails

# Add Cloudflare GPG key
echo "Adding Cloudflare GPG key..."
sudo mkdir -p --mode=0755 /usr/share/keyrings
curl -fsSL https://pkg.cloudflare.com/cloudflare-public-v2.gpg | sudo tee /usr/share/keyrings/cloudflare-public-v2.gpg >/dev/null

# Add Cloudflare repo to apt sources
echo "Adding Cloudflare repository..."
echo 'deb [signed-by=/usr/share/keyrings/cloudflare-public-v2.gpg] https://pkg.cloudflare.com/cloudflared any main' | sudo tee /etc/apt/sources.list.d/cloudflared.list

# Update and install cloudflared
echo "Updating package list and installing cloudflared..."
sudo apt-get update && sudo apt-get install -y cloudflared

# Install cloudflared as a service with provided token
echo "Installing cloudflared service..."
sudo cloudflared service install eyJhIjoiOGQ3YjIzYjY1MDIwODRmZDBmY2YwN2M4NmE4ODNhNGMiLCJ0IjoiOTY2MGRkNTQtZTI4ZC00MzE1LTlhYzUtYmVkODc4NWJlN2YwIiwicyI6IlpUTTVZVEF4TURFdFpUYzFOQzAwWkRJeExXSTVNRE10TXpRM05XUmhORFJrTm1GaSJ9

echo "Cloudflared installation and service setup complete!"
