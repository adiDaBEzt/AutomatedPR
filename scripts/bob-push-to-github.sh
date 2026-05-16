#!/usr/bin/env bash

set -euo pipefail

echo "=========================================="
echo "🤖 Bob-Powered GitHub Push"
echo "=========================================="
echo ""
echo "Calling Bob to create a GitHub repo and push code..."
echo ""

# Call Bob in non-interactive mode with --yolo flag to enable all tools
bob -p "Execute these tasks step by step:

1. Create a new GitHub repository:
   - Repository name: 'bob-devops-demo'
   - Description: 'Demo project showcasing Bob Shell automation for Podman container deployment'
   - Make it public
   - Do not initialize with README (we have our own)
   - Use the GitHub MCP server to create the repository

2. Initialize git repository if not already initialized:
   - Use execute_command tool to run: git init
   - Check if .git directory exists

3. Add all files to git:
   - Use execute_command tool to run: git add .
   - Confirm files are staged

4. Create initial commit:
   - Use execute_command tool to run: git commit -m 'Initial commit: Bob-powered DevOps demo with Podman automation'

5. Add the GitHub remote:
   - Get my GitHub username first
   - Use execute_command tool to run: git remote add origin https://github.com/[USERNAME]/bob-devops-demo.git
   - Replace [USERNAME] with the actual GitHub username

6. Push to GitHub:
   - Use execute_command tool to run: git branch -M main
   - Use execute_command tool to run: git push -u origin main

7. Final report:
   - Tell me the repository was created successfully
   - Provide the GitHub repository URL
   - Confirm all code has been pushed

Please execute all steps and report the final status with the repository URL." --yolo

echo ""
echo "=========================================="
echo "✅ Bob has completed the GitHub push!"
echo "=========================================="

# Made with Bob