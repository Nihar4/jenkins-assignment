# Jenkins/GitHub Integration - Step by Step Guide

## Part A: Integrate Jenkins with GitHub Repository

### Step 1: Install Jenkins (if not already installed)

**For macOS:**

```bash
brew install jenkins-lts
brew services start jenkins-lts
```

**For Windows:**

1. Download Jenkins from https://www.jenkins.io/download/
2. Run the Windows installer
3. Follow the installation wizard

**Screenshot Location #1:** Take a screenshot of your local terminal showing Jenkins installation or running Jenkins service.

### Step 2: Access Jenkins and Install Required Plugins

1. Open browser and navigate to `http://localhost:8080`
2. Unlock Jenkins using the initial admin password
3. Install suggested plugins

**Install These Specific Plugins:**

- Go to "Manage Jenkins" → "Manage Plugins"
- Install:
  - Git plugin
  - GitHub plugin
  - GitHub Integration plugin
  - Pipeline plugin
  - Blue Ocean (optional but recommended)

**Screenshot Location #2:** Take a screenshot of Jenkins showing the installed plugins list (Manage Jenkins → Manage Plugins → Installed tab).

### Step 3: Configure Jenkins for GitHub Integration

1. Go to "Manage Jenkins" → "Configure System"
2. Scroll to "GitHub" section
3. Add GitHub Server (if needed) or configure credentials

**Screenshot Location #3:** Take a screenshot of the Jenkins Configure System page showing GitHub configuration.

### Step 4: Generate GitHub Personal Access Token

1. Go to GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token with these scopes:
   - `repo` (all)
   - `admin:repo_hook`
3. Copy the token (you'll need it in Jenkins)

**Screenshot Location #4:** Take a screenshot of GitHub showing the created token page or the token scope selection.

### Step 5: Add GitHub Credentials in Jenkins

1. Go to "Manage Jenkins" → "Credentials"
2. Click "Add Credentials"
3. Select "Secret text" as kind
4. Paste your GitHub Personal Access Token
5. Set ID as "github-token" (or any name you prefer)
6. Click "OK"

**Screenshot Location #5:** Take a screenshot of Jenkins Credentials page showing your added GitHub credentials.

### Step 6: Create a New Jenkins Job

1. Click "New Item" on Jenkins dashboard
2. Enter job name (e.g., "jenkins-github-integration")
3. Select "Pipeline" as job type
4. Click "OK"

**Screenshot Location #6:** Take a screenshot of Jenkins job creation page.

### Step 7: Configure Pipeline Job

1. In the job configuration:
   - **Definition:** Select "Pipeline script from SCM"
   - **SCM:** Select "Git"
   - **Repository URL:** Enter your GitHub repository URL
   - **Credentials:** Select your GitHub credentials
   - **Branch:** `*/main` or `*/master`
   - **Script Path:** `Jenkinsfile`
2. Click "Save"

**Screenshot Location #7:** Take a screenshot of the pipeline configuration showing SCM setup and repository URL.

### Step 8: Run Your First Build

1. Click "Build Now" on your pipeline job
2. Wait for the build to complete
3. Click on the build number and select "Console Output"

**Screenshot Location #8:** Take a screenshot of the build console output showing successful build.

---

## Part B: Implement Build Triggers (Webhooks)

### Step 9: Configure GitHub Webhook

1. In your GitHub repository, go to "Settings" → "Webhooks"
2. Click "Add webhook"
3. Configure:
   - **Payload URL:** `http://your-jenkins-url:8080/github-webhook/` (adjust port if different)
     - If testing locally, you'll need to expose Jenkins (see local setup below)
   - **Content type:** application/json
   - **Which events:** Select "Just the push event" (or configure as needed)
   - **Active:** Checked
4. Click "Add webhook"

**Screenshot Location #9:** Take a screenshot of GitHub webhook configuration page showing the webhook settings.

### Step 10: Configure Jenkins to Accept Webhooks

1. In Jenkins job configuration, go to "Build Triggers" section
2. Check "GitHub hook trigger for GITScm polling"
3. Save the configuration

**Alternative:** Configure "Poll SCM" trigger instead:

- Check "Poll SCM"
- Set schedule: `H/5 * * * *` (poll every 5 minutes)

**Screenshot Location #10:** Take a screenshot of Jenkins job configuration showing build triggers enabled.

### Step 11: Test Webhook Integration

1. Make a small change to your repository (e.g., update README.md)
2. Commit and push changes
3. Verify Jenkins automatically triggers a build

**Screenshot Location #11:** Take a screenshot of Jenkins showing an automatically triggered build (note the "Started by GitHub hook" text).

### Optional: Local Development Setup

If running Jenkins locally and need to receive webhooks:

**Option 1: Use ngrok (Recommended)**

```bash
# Install ngrok
brew install ngrok  # macOS
# or download from https://ngrok.com/

# Start tunnel
ngrok http 8080

# Use the provided URL in webhook payload URL
# Example: https://abc123.ngrok.io/github-webhook/
```

**Option 2: Use localtunnel**

```bash
npm install -g localtunnel
lt --port 8080

# Use the provided URL in webhook
```

**Screenshot Location #12 (Optional):** Take a screenshot of ngrok/localtunnel showing your tunnel URL.

---

## Part C: GitHub Projects Quickstart

### Step 12: Create GitHub Project

1. In your GitHub repository, click on "Projects" tab
2. Click "New project"
3. Select "Board" template (not Table)
4. Click "Create project"

**Screenshot Location #13:** Take a screenshot of the new GitHub project board showing empty board layout.

### Step 13: Add Issues to Your Project

1. Go to "Issues" tab in your repository
2. Create several issues:
   - "Set up Jenkins pipeline"
   - "Configure GitHub webhook"
   - "Test automated builds"
   - "Document setup process"
3. Add these issues to your project

**Screenshot Location #14:** Take a screenshot of your GitHub project showing issues added to the board.

### Step 14: Create Project Fields

1. In your project, click "..." menu → "Customize"
2. Click "+ Add field"

#### Add Iteration Field:

- Create field named "Iteration"
- Select type "Iteration"

#### Add Priority Field:

- Create field named "Priority"
- Select type "Single select"
- Add options: "High", "Medium", "Low"

**Screenshot Location #15:** Take a screenshot of the custom fields configuration page showing your new fields.

### Step 15: Add Draft Issues

1. In your project board, click "..." → "Create draft issue"
2. Create 2-3 draft issues with different priorities and iterations
3. Convert draft issues to real issues as needed

**Screenshot Location #16:** Take a screenshot of your project board showing draft issues.

### Step 16: Add Values to Issues

1. Select an issue from your project
2. Click on the custom fields (Priority, Iteration)
3. Assign values:
   - Priority: High/Medium/Low
   - Iteration: Select appropriate iteration
4. Repeat for multiple issues

**Screenshot Location #17:** Take a screenshot showing an issue with priority and iteration values assigned.

### Step 17: Create Grouped Views

1. In your project, click "Group by" dropdown
2. Select "Priority" to group issues by priority
3. Verify issues are now grouped

**Screenshot Location #18:** Take a screenshot of project board grouped by priority.

### Step 18: Save Priority View

1. With Priority grouping active, click "..." → "Save"
2. Name the view "Priority View"
3. Click "Save"

**Screenshot Location #19:** Take a screenshot of the saved views dropdown showing "Priority View".

### Step 19: Add Board Layout

1. Ensure your project is using "Board" layout (not table)
2. If not already on board, click to switch to board view
3. Verify you can move issues between columns

**Screenshot Location #20:** Take a screenshot showing the board layout with issues in different columns (To do, In progress, Done, etc.).

### Step 20: Configure Built-in Automation

1. In your project, click "Automation" in the right sidebar
2. Review available automation rules
3. Enable at least one rule:
   - **Auto-add PRs to project:** Enable
   - **Auto-move issues on status change:** Configure

**Screenshot Location #21:** Take a screenshot of the Automation panel showing enabled automation rules.

---

## Summary of Screenshots Required

1. ✅ Jenkins installation/running
2. ✅ Installed plugins list
3. ✅ Jenkins Configure System page
4. ✅ GitHub personal access token
5. ✅ Jenkins Credentials
6. ✅ Jenkins job creation
7. ✅ Pipeline configuration
8. ✅ Successful build console output
9. ✅ GitHub webhook configuration
10. ✅ Build triggers configuration
11. ✅ Automatically triggered build
12. ✅ ngrok/localtunnel setup (optional)
13. ✅ Empty GitHub project board
14. ✅ Issues added to project
15. ✅ Custom fields configuration
16. ✅ Draft issues
17. ✅ Issue with priority/iteration values
18. ✅ Project grouped by priority
19. ✅ Saved views
20. ✅ Board layout with multiple columns
21. ✅ Automation configuration

---

## Files Created

- `README.md` - Project overview
- `Jenkinsfile` - Jenkins pipeline definition
- `.gitignore` - Git ignore rules
- `JENKINS_SETUP.md` - This comprehensive guide

---

## Next Steps

1. Create your GitHub repository
2. Push these files to your repository
3. Follow the steps above in sequence
4. Take all required screenshots
5. Submit as per homework requirements

---

## Troubleshooting

### Jenkins won't start

```bash
# Check if Jenkins is running
brew services list

# Restart Jenkins
brew services restart jenkins-lts
```

### Cannot connect to GitHub

- Verify your personal access token has correct scopes
- Check that the token hasn't expired
- Ensure GitHub credentials are properly configured in Jenkins

### Webhook not triggering builds

- Verify webhook URL is correct
- Check webhook delivery logs in GitHub
- Verify "GitHub hook trigger" is enabled in Jenkins job
- For local development, ensure tunnel is active

### Pipeline fails

- Check console output for errors
- Verify Jenkinsfile syntax
- Ensure Git repository URL is correct
- Verify credentials have necessary permissions
