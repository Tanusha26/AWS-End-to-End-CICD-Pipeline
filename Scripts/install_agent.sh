
#!/bin/bash

# Install AWS CodeDeploy Agent on Ubuntu 26.04

set -e

echo "Updating package lists..."
sudo apt update

echo "Installing wget..."
sudo apt install wget -y

echo "Downloading CodeDeploy Agent installer..."

cd /home/ubuntu

wget https://aws-codedeploy-ap-south-1.s3.ap-south-1.amazonaws.com/latestv2/install

echo "Giving execution permission..."
chmod +x ./install

echo "Installing AWS CodeDeploy Agent..."
sudo ./install auto

echo "Checking CodeDeploy Agent status..."
sudo systemctl status codedeploy-agent --no-pager
