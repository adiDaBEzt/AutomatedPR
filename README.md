# Bob Shell DevOps Demo

This repository is a small demo that shows how `bob` can be used in DevOps-style automation workflows, especially for pull request review, CI helper use cases, and GitHub Enterprise MCP-based automation.

## What is in this demo

This demo includes:

- a tiny frontend app in [`demo-app/index.html`](demo-app/index.html)
- styling in [`demo-app/styles.css`](demo-app/styles.css)
- browser logic in [`demo-app/app.js`](demo-app/app.js)
- a Podman-ready [`Containerfile`](Containerfile)
- automation scripts in [`scripts/`](scripts/) for build, deploy, PR review, and project summary
- GitHub Actions workflow in [`.github/workflows/bob-review.yml`](.github/workflows/bob-review.yml) for automated PR reviews
- an MCP configuration in [`.bob/mcp.json`](.bob/mcp.json) for GitHub Enterprise access

## GitHub Actions Workflow

This demo includes a GitHub Actions workflow that automatically reviews pull requests using Bob Shell with API key authentication.

### Setup Requirements

1. **Add BOBSHELL_API_KEY secret**: In your GitHub repository settings, add a secret named `BOBSHELL_API_KEY` with your Bob Shell API key.

2. **Workflow triggers**: The workflow runs automatically when:
   - A pull request is opened
   - New commits are pushed to an open PR
   - A closed PR is reopened

3. **What it does**:
   - Fetches the PR diff
   - Runs Bob Shell in detached mode (no manual login required)
   - Generates a code review with findings grouped by severity
   - Posts the review as a PR comment

### Workflow File

See [`.github/workflows/bob-review.yml`](.github/workflows/bob-review.yml) for the complete workflow configuration.

### Testing the Workflow

To test the workflow:

1. Create a new branch and make changes
2. Push the branch and open a pull request
3. The workflow will automatically run and post a review comment
4. Check the Actions tab to see the workflow execution logs

## How to Configure the BOBSHELL_API_KEY

1. Go to your repository settings
2. Navigate to **Secrets and variables** → **Actions**
3. Click **New repository secret**
4. Name: `BOBSHELL_API_KEY`
5. Value: Your Bob Shell API key
6. Click **Add secret**

## Made with Bob Shell 🤖