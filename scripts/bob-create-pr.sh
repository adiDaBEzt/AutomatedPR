#!/usr/bin/env bash

set -euo pipefail

# Check for API key
if [ -z "${BOBSHELL_API_KEY:-}" ]; then
  echo "ERROR: BOBSHELL_API_KEY environment variable is not set." >&2
  echo "Please set it with: export BOBSHELL_API_KEY='your-api-key'" >&2
  exit 1
fi

echo "=========================================="
echo "🤖 Bob-Powered PR Creation"
echo "=========================================="
echo ""
echo "Calling Bob to create a branch, push changes, and open a PR (detached mode with API key)..."
echo ""

# Call Bob in non-interactive mode with API key authentication and --yolo flag
bob --accept-license --auth-method api-key -p "Execute these tasks step by step to create a pull request on the AutomatedPR repository:

1. Check current git status:
   - Use execute_command tool to run: git status
   - Identify any uncommitted changes

2. Create a new feature branch:
   - Use execute_command tool to run: git checkout -b feature/test-bob-review
   - Confirm branch was created

3. Stage all changes:
   - Use execute_command tool to run: git add .
   - Confirm files are staged

4. Create a commit:
   - Use execute_command tool to run: git commit -m 'feat: Add demo files for Bob automated review testing'
   - Confirm commit was created

5. Push the branch to GitHub:
   - Use execute_command tool to run: git push -u origin feature/test-bob-review
   - Confirm push was successful

6. Create a pull request using GitHub MCP:
   - Repository owner: adiDaBEzt
   - Repository name: AutomatedPR
   - Head branch: feature/test-bob-review
   - Base branch: main
   - Title: '🤖 Test Bob Automated PR Review'
   - Body: 'This PR tests the automated Bob Shell review workflow.
   
## What's Changed
- Added demo application files
- Added automation scripts
- Added documentation

## Testing
This PR will trigger the Bob review workflow automatically. The workflow will:
1. Fetch the PR diff
2. Run Bob Shell in detached mode
3. Generate a code review
4. Post the review as a comment

Let's see Bob in action! 🚀'
   - Use the GitHub MCP create_pull_request tool

7. Final report:
   - Tell me the PR was created successfully
   - Provide the PR URL
   - Confirm the Bob review workflow will run automatically

Please execute all steps and report the final status with the PR URL." --yolo

echo ""
echo "=========================================="
echo "✅ Bob has completed the PR creation!"
echo "=========================================="

# Made with Bob