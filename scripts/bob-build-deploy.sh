#!/usr/bin/env bash

set -euo pipefail

# Check for API key
if [ -z "${BOBSHELL_API_KEY:-}" ]; then
  echo "ERROR: BOBSHELL_API_KEY environment variable is not set." >&2
  echo "Please set it with: export BOBSHELL_API_KEY='your-api-key'" >&2
  exit 1
fi

echo "=========================================="
echo "🤖 Bob-Powered Build & Deploy"
echo "=========================================="
echo ""
echo "Calling Bob to build, deploy, test, and troubleshoot (detached mode with API key)..."
echo ""

# Call Bob in non-interactive mode with API key authentication and --yolo flag
bob --accept-license --auth-method api-key -p "Execute these tasks step by step:

1. Build the Podman image:
   - Use execute_command tool to run: podman build -t bob-devops-demo -f ./Containerfile .
   - Confirm build success

2. Clean up existing container:
   - Use execute_command tool to run: podman stop bob-demo-container 2>/dev/null || true
   - Use execute_command tool to run: podman rm bob-demo-container 2>/dev/null || true

3. Deploy the new container:
   - Use execute_command tool to run: podman run -d --name bob-demo-container -p 8080:8080 bob-devops-demo
   - Confirm deployment success

4. Verify the container is running:
   - Use execute_command tool to run: podman ps --filter name=bob-demo-container --format 'Container: {{.Names}} | ID: {{.ID}} | Status: {{.Status}} | Ports: {{.Ports}}'

5. Test with curl:
   - Use execute_command tool to run: curl -s http://localhost:8080
   - Check if the response contains HTML content

6. If curl test fails, troubleshoot:
   - Check container logs: podman logs bob-demo-container
   - Check if nginx is listening on the correct port inside container: podman exec bob-demo-container netstat -tlnp | grep 8080
   - Verify the port mapping is correct
   - If port mapping is wrong (8080:80 instead of 8080:8080), fix it:
     * Stop and remove the container
     * Redeploy with correct mapping: podman run -d --name bob-demo-container -p 8080:8080 bob-devops-demo
     * Test again with curl

7. Final report:
   - Tell me if the container is accessible at http://localhost:8080
   - Show me a snippet of the HTML response from curl
   - Confirm everything is working

Please execute all steps, troubleshoot if needed, and report the final status." --yolo

echo ""
echo "=========================================="
echo "✅ Bob has completed the deployment!"
echo "=========================================="

# Made with Bob