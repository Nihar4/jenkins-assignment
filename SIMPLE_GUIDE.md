# Simple Guide - 10 Screenshots Only

## Quick Overview

You only need **10 key screenshots** to demonstrate Jenkins-GitHub integration.

## Your 10 Required Screenshots

### Part A: Jenkins Setup (Screenshots 1-5)

1. **Jenkins Running** - Terminal showing Jenkins service running
2. **Plugins Installed** - Jenkins plugins page
3. **GitHub Credentials Added** - Jenkins credentials page with your GitHub token
4. **Pipeline Configured** - Jenkins job configuration showing Git URL
5. **Successful Build** - Build console output showing success

### Part B: Webhooks (Screenshots 6-7)

6. **GitHub Webhook Configured** - GitHub repository webhooks page
7. **Build Triggered Automatically** - Jenkins showing build started by webhook

### Part C: GitHub Projects (Screenshots 8-10)

8. **Empty Project Board** - GitHub project board (empty or with issues)
9. **Custom Fields Added** - Project showing Priority and Iteration fields
10. **Grouped by Priority** - Board showing issues grouped by priority with values assigned

---

## Step-by-Step Instructions

### Setup: Install Jenkins

```bash
# Run automated setup
./setup-jenkins.sh

# Or manually
brew install jenkins-lts
brew services start jenkins-lts
```

**Screenshot #1:** Take a screenshot of terminal showing `brew services list | grep jenkins`

Access Jenkins: http://localhost:8080

### Step 1: Install Plugins

1. Go to **Manage Jenkins** → **Manage Plugins**
2. Install these plugins (if not already installed):
   - Git plugin
   - GitHub plugin
   - Pipeline plugin
3. Click **Install without restart** or **Download now and install after restart**

**Screenshot #2:** Take a screenshot of the Installed plugins tab

### Step 2: Create GitHub Token

1. Go to GitHub.com → Your profile icon → **Settings**
2. Click **Developer settings** → **Personal access tokens** → **Tokens (classic)**
3. Click **Generate new token (classic)**
4. Name it: "Jenkins Integration"
5. Select scopes: `repo` (all) and `admin:repo_hook`
6. Click **Generate token**
7. **Copy the token immediately** (you won't see it again!)

### Step 3: Add Credentials in Jenkins

1. In Jenkins, go to **Manage Jenkins** → **Credentials**
2. Click **Global** → **Add Credentials**
3. Select:
   - **Kind:** Secret text
   - **Secret:** Paste your GitHub token
   - **ID:** github-token
   - **Description:** GitHub Personal Access Token
4. Click **OK**

**Screenshot #3:** Take a screenshot of Jenkins Credentials page showing your token

### Step 4: Create Pipeline Job

1. Click **New Item** on Jenkins dashboard
2. Enter job name: `jenkins-github-integration`
3. Select **Pipeline**
4. Click **OK**

### Step 5: Configure Pipeline

1. In job configuration, scroll to **Pipeline** section
2. Set:
   - **Definition:** Pipeline script from SCM
   - **SCM:** Git
   - **Repository URL:** `https://github.com/Nihar4/jenkins-assignment.git`
   - **Credentials:** Select your github-token
   - **Branches to build:** `*/main`
   - **Script Path:** Jenkinsfile
3. Click **Save**

**Screenshot #4:** Take a screenshot of the Pipeline section showing repository URL, credentials selected, and branch configured

### Step 6: Run First Build

1. Click **Build Now**
2. Click on the build number (#1)
3. Click **Console Output**
4. Wait for build to complete

**Screenshot #5:** Take a screenshot of console output showing successful build (look for "Finished: SUCCESS")

### Step 7: Configure Webhook in GitHub

1. Go to your GitHub repository: https://github.com/Nihar4/jenkins-assignment
2. Click **Settings** → **Webhooks**
3. Click **Add webhook**
4. For **Payload URL**:
   - If Jenkins is on remote server: `http://your-jenkins-url:8080/github-webhook/`
   - If testing locally, see "Local Testing Setup" below
5. Set **Content type:** application/json
6. Select **Just the push event**
7. Click **Add webhook**

**Screenshot #6:** Take a screenshot of the webhook configuration page showing the URL and settings

### Step 8: Enable Build Triggers in Jenkins

1. Go back to your Jenkins job
2. Click **Configure**
3. Scroll to **Build Triggers** section
4. Check **GitHub hook trigger for GITScm polling**
5. Click **Save**

### Step 9: Test Automatic Trigger

1. Make a small change to your README.md on GitHub
2. Commit the change
3. Watch Jenkins dashboard - a new build should start automatically
4. Open the build details
5. In the left sidebar, look for **"Started by GitHub hook"**

**Screenshot #7:** Take a screenshot showing the build was "Started by GitHub hook" or "Triggered by GitHub webhook"

### Optional: Local Testing Setup

If Jenkins is on your local machine, webhooks need a public URL. Use ngrok:

```bash
# Install ngrok
brew install ngrok

# Start tunnel
ngrok http 8080

# Use the provided URL (e.g., https://abc123.ngrok.io/github-webhook/)
# in GitHub webhook configuration
```

### Step 10: Create GitHub Project

1. Go to your GitHub repository: https://github.com/Nihar4/jenkins-assignment
2. Click **Projects** tab
3. Click **New project**
4. Select **Board** layout
5. Click **Create project**

**Screenshot #8:** Take a screenshot of your empty (or newly created) project board

### Step 11: Add Custom Fields

1. In your project, click **"...** (three dots) menu → **Customize**
2. Click **+ Add field**

#### Add Priority Field:
- Field name: Priority
- Type: **Single select**
- Add options:
  - High
  - Medium
  - Low
- Click **Save field**

#### Add Iteration Field:
- Click **+ Add field** again
- Field name: Iteration
- Type: **Iteration**
- Click **Save field**

**Screenshot #9:** Take a screenshot of the custom fields configuration showing both Priority and Iteration fields

### Step 12: Create Issues and Assign Values

1. Go to repository **Issues** tab
2. Create 4-5 issues (e.g., "Set up Jenkins", "Configure webhook", etc.)
3. Add them to your project
4. For each issue, click on it and assign:
   - Priority value (High/Medium/Low)
   - Iteration value

### Step 13: Group and View

1. In your project board, click **Group by** dropdown
2. Select **Priority**
3. Verify issues are grouped by priority

**Screenshot #10:** Take a screenshot of the board grouped by Priority showing issues with values assigned and in different priority groups

---

## Screenshot Summary

1. ✅ Jenkins service running (terminal)
2. ✅ Jenkins plugins installed
3. ✅ GitHub credentials in Jenkins
4. ✅ Pipeline configuration with Git URL
5. ✅ Successful build console output
6. ✅ GitHub webhook configured
7. ✅ Auto-triggered build (webhook)
8. ✅ Empty GitHub project board
9. ✅ Custom fields (Priority & Iteration)
10. ✅ Board grouped by Priority with values

## Submission

Create a document with these 10 screenshots labeled #1-#10 with brief captions.

---

## Need Help?

- See **JENKINS_SETUP.md** for detailed troubleshooting
- See **QUICK_START.md** for command reference
- See **SUBMISSION_CHECKLIST.md** for verification

