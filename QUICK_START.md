# Quick Start Guide

## Prerequisites Checklist

Before starting, ensure you have:

- [ ] Git installed
- [ ] GitHub account
- [ ] Jenkins installed (see installation instructions below)
- [ ] Text editor or IDE
- [ ] Terminal/Command Prompt access

## Installation Quick Reference

### Install Jenkins on macOS

```bash
# Install Jenkins
brew install jenkins-lts

# Start Jenkins
brew services start jenkins-lts

# Access Jenkins
open http://localhost:8080
```

### Install Jenkins on Windows

1. Download from https://www.jenkins.io/download/
2. Run installer as administrator
3. Access at http://localhost:8080

### Install Jenkins on Linux

```bash
# Add Jenkins repository
wget -q -O - https://pkg.jenkins.io/debian/jenkins.io-2023.key | sudo apt-key add -
sudo sh -c 'echo deb http://pkg.jenkins.io/debian-stable binary/ > /etc/apt/sources.list.d/jenkins.list'
sudo apt-get update

# Install Jenkins
sudo apt-get install jenkins

# Start Jenkins
sudo systemctl start jenkins
sudo systemctl enable jenkins

# Access Jenkins
# Check initial password: sudo cat /var/lib/jenkins/secrets/initialAdminPassword
```

## Quick Command Reference

### Start/Stop Jenkins (macOS)

```bash
# Start
brew services start jenkins-lts

# Stop
brew services stop jenkins-lts

# Restart
brew services restart jenkins-lts

# Check status
brew services list | grep jenkins
```

### Start/Stop Jenkins (Windows)

```powershell
# Check status
Get-Service Jenkins

# Start
Start-Service Jenkins

# Stop
Stop-Service Jenkins

# Restart
Restart-Service Jenkins
```

### Start/Stop Jenkins (Linux)

```bash
# Start
sudo systemctl start jenkins

# Stop
sudo systemctl stop jenkins

# Restart
sudo systemctl restart jenkins

# Check status
sudo systemctl status jenkins

# Enable auto-start
sudo systemctl enable jenkins
```

## Task Breakdown

### Task A: Jenkins-GitHub Integration (Steps 1-8)

Estimated time: 1-2 hours

- Install Jenkins and plugins
- Configure GitHub credentials
- Create pipeline job
- Test build

### Task B: Build Triggers (Steps 9-12)

Estimated time: 30-60 minutes

- Set up webhooks
- Configure build triggers
- Test automatic builds

### Task C: GitHub Projects (Steps 13-21)

Estimated time: 1 hour

- Create project board
- Add issues and custom fields
- Configure automation

## Screenshot Checklist

Use this checklist to track your screenshots:

- [ ] Screenshot 1: Jenkins installation/running
- [ ] Screenshot 2: Installed plugins
- [ ] Screenshot 3: Configure System page
- [ ] Screenshot 4: GitHub token creation
- [ ] Screenshot 5: Jenkins credentials
- [ ] Screenshot 6: Job creation page
- [ ] Screenshot 7: Pipeline configuration
- [ ] Screenshot 8: Build console output
- [ ] Screenshot 9: GitHub webhook config
- [ ] Screenshot 10: Build triggers config
- [ ] Screenshot 11: Auto-triggered build
- [ ] Screenshot 12: ngrok setup (optional)
- [ ] Screenshot 13: Empty project board
- [ ] Screenshot 14: Issues added
- [ ] Screenshot 15: Custom fields
- [ ] Screenshot 16: Draft issues
- [ ] Screenshot 17: Issue with values
- [ ] Screenshot 18: Grouped by priority
- [ ] Screenshot 19: Saved views
- [ ] Screenshot 20: Board layout
- [ ] Screenshot 21: Automation config

## Common Issues and Solutions

### Issue: Cannot access Jenkins

**Solution:**

- Check if Jenkins is running: `brew services list` (macOS)
- Try different port if 8080 is occupied
- Check firewall settings

### Issue: Cannot connect to GitHub

**Solution:**

- Verify personal access token is valid
- Check token has correct scopes (repo, admin:repo_hook)
- Clear credentials and re-add them in Jenkins

### Issue: Webhook not working locally

**Solution:**

- Use ngrok or localtunnel to expose Jenkins
- Update webhook URL to use tunnel URL
- Keep tunnel running while testing

### Issue: Build fails immediately

**Solution:**

- Check Jenkinsfile syntax
- Verify repository URL is correct
- Ensure credentials are properly configured
- Check build console for specific errors
