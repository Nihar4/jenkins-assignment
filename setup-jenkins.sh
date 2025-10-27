#!/bin/bash

# Jenkins Setup Script for macOS
# This script helps install and configure Jenkins

set -e

echo "========================================="
echo "Jenkins Setup Script"
echo "========================================="
echo ""

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "Homebrew is not installed. Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    echo "✓ Homebrew is installed"
fi

# Check if Jenkins is installed
if brew list jenkins-lts &> /dev/null; then
    echo "✓ Jenkins is already installed"
else
    echo "Installing Jenkins..."
    brew install jenkins-lts
    echo "✓ Jenkins installed successfully"
fi

# Start Jenkins
echo ""
echo "Starting Jenkins service..."
brew services start jenkins-lts

# Wait a moment for Jenkins to start
sleep 5

# Get the initial admin password
JENKINS_HOME="$HOME/.jenkins"
if [ -d "$JENKINS_HOME" ]; then
    INITIAL_PASSWORD=$(cat "$JENKINS_HOME/secrets/initialAdminPassword" 2>/dev/null || echo "Password file not found yet")
else
    INITIAL_PASSWORD="Password file not yet created"
fi

echo ""
echo "========================================="
echo "Jenkins Setup Complete!"
echo "========================================="
echo ""
echo "Jenkins is now running at: http://localhost:8080"
echo ""
echo "Initial Admin Password:"
if [ "$INITIAL_PASSWORD" != "Password file not yet created" ]; then
    echo "$INITIAL_PASSWORD"
    echo ""
    echo "If the file is not yet created, you can find it at:"
    echo "$JENKINS_HOME/secrets/initialAdminPassword"
else
    echo "Password file not yet created. Please wait a moment and check:"
    echo "$JENKINS_HOME/secrets/initialAdminPassword"
    echo ""
    echo "Or run: cat ~/.jenkins/secrets/initialAdminPassword"
fi
echo ""
echo "Next steps:"
echo "1. Open http://localhost:8080 in your browser"
echo "2. Enter the initial admin password"
echo "3. Install suggested plugins"
echo "4. Create your admin user"
echo "5. Follow the setup guide in JENKINS_SETUP.md"
echo ""
echo "To stop Jenkins: brew services stop jenkins-lts"
echo "To restart Jenkins: brew services restart jenkins-lts"
echo ""
echo "========================================="

