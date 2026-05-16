# Quick Commands Reference

## Setup: Export Bob Shell API Key

**Required for all scripts below:**

```bash
export BOBSHELL_API_KEY="bob_prod_bob-user_5tEfCQ91CPdb6RgPFMFWsUQCg1ebKPZa4urLvcA91RgfVr2ZjNEurW4fuVdQ9uBhqQkdwuUqzkUFYN1b1a22gVjR_Gt7fqQhsp1Qf1k5TAANABULbMPPUpCxeGPLsCAaegBdx"
```

All scripts now use Bob Shell in detached mode with API key authentication (no manual login required).

## Bob Shell with API Key (Detached Mode)

```bash
bob --accept-license --auth-method api-key -p "Explain this project"
```
Use Bob Shell in non-interactive mode with API key authentication

## GitHub Actions Workflow

The repository includes an automated PR review workflow at `.github/workflows/bob-review.yml`

**Setup:**
1. Add `BOBSHELL_API_KEY` secret to your GitHub repository settings
2. The workflow automatically runs on PR events (opened, synchronize, reopened)
3. Bob reviews the PR diff and posts a comment with findings

**Trigger manually:**
- Open a pull request
- Push new commits to an existing PR
- Reopen a closed PR

## Project Scripts

```bash
bash scripts/bob-build-deploy.sh
```
Build image, deploy container, test with curl, and troubleshoot automatically

```bash
bash scripts/bob-create-pr.sh
```
Create a feature branch, push changes, and open a PR to test the automated Bob review workflow

```bash
bash scripts/bob-pr-review.sh
```
Review pull requests with Bob (local script version)

```bash
bash scripts/bob-project-summary.sh
```
Generate project summary with Bob

## Testing the GitHub Workflow Locally

```bash
# Set your API key
export BOBSHELL_API_KEY="your-api-key-here"

# Create a test PR diff
git diff main > pr.diff

# Run Bob review manually
bob --accept-license --auth-method api-key -p "Review the PR diff in pr.diff file. Provide findings grouped by severity."
```