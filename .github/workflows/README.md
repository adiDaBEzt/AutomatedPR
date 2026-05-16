# GitHub Actions Workflows

This repository includes automated workflows powered by Bob Shell.

## 🤖 Bob Review (`bob-review.yml`)

**Trigger:** When a PR is opened, synchronized, or reopened

**What it does:**
- Fetches the PR diff
- Bob analyzes the code changes
- Posts a detailed code review comment with findings
- Groups issues by severity (blocker/nit/question)

**Requirements:**
- `BOBSHELL_API_KEY` secret must be configured

---

## 🏷️ Bob Issue Triage (`bob-issue-triage.yml`)

**Trigger:** When an issue is opened or reopened

**What it does:**
1. **Analyzes** the issue title and body using AI
2. **Categorizes** the issue (bug, feature, documentation, question, enhancement)
3. **Assigns priority** (high, medium, low) based on content
4. **Applies labels** automatically (e.g., "bug", "enhancement", "needs-investigation")
5. **Posts a comment** that:
   - Thanks the reporter
   - Summarizes the issue
   - Suggests next steps
   - Asks clarifying questions if needed

**Example Labels Applied:**
- Category: `bug`, `feature`, `documentation`, `question`, `enhancement`
- Priority: `priority:high`, `priority:medium`, `priority:low`
- Additional: `needs-investigation`, `good-first-issue`, `security`, etc.

**Requirements:**
- `BOBSHELL_API_KEY` secret must be configured

---

## Setup Instructions

### 1. Configure Bob Shell API Key

1. Get your API key from https://bob.ibm.com
2. Go to your repository Settings → Secrets and variables → Actions
3. Create a new secret named `BOBSHELL_API_KEY`
4. Paste your API key as the value

### 2. Enable Workflows

Both workflows are automatically enabled when you push them to the `.github/workflows/` directory.

### 3. Test the Workflows

**Test PR Review:**
```bash
# Create a new branch and make some changes
git checkout -b test-review
echo "console.log('test');" >> demo-app/app.js
git add demo-app/app.js
git commit -m "Add test code"
git push origin test-review

# Create a PR on GitHub
gh pr create --title "Test PR Review" --body "Testing Bob's review workflow"
```

**Test Issue Triage:**
```bash
# Create a test issue
gh issue create --title "Bug: App crashes on startup" --body "When I run the app, it crashes immediately. Steps to reproduce: 1. Open app 2. It crashes"
```

---

## Customization

### Modify Review Criteria

Edit `.github/workflows/bob-review.yml` and update the prompt in the "Run Bob Shell review" step to change what Bob looks for.

### Modify Triage Logic

Edit `.github/workflows/bob-issue-triage.yml` and update the prompt in the "Run Bob Shell triage" step to change:
- Label suggestions
- Priority criteria
- Comment style
- Categories

### Add More Labels

Create labels in your repository:
```bash
gh label create "needs-investigation" --color "FFA500" --description "Requires further investigation"
gh label create "good-first-issue" --color "7057FF" --description "Good for newcomers"
gh label create "priority:high" --color "D73A4A" --description "High priority"
gh label create "priority:medium" --color "FBCA04" --description "Medium priority"
gh label create "priority:low" --color "0E8A16" --description "Low priority"
```

---

## Troubleshooting

### Workflow fails with "API Key verification failed"
- Your `BOBSHELL_API_KEY` is invalid or expired
- Update the secret with a fresh key from https://bob.ibm.com

### Bob doesn't post a comment
- Check the workflow logs in the Actions tab
- Ensure the markers (`<<<BOB_REVIEW_BEGIN>>>`) are present in Bob's output
- Verify Bob has the correct permissions

### Labels aren't applied
- Make sure the labels exist in your repository
- Check that the workflow has `issues: write` permission
- Review the workflow logs for errors

---

## Learn More

- [Bob Shell Documentation](https://bob.ibm.com/docs)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [GitHub CLI Documentation](https://cli.github.com/manual/)