#!/bin/bash
# SessionStart hook: Run Douyin VWorld repository/project health check
# Non-blocking informational hook

set +e

if [ ! -f "tools/check-douyin-vworld-project.sh" ]; then
  echo "=== Project Health Check ==="
  echo "Health checker not found at tools/check-douyin-vworld-project.sh"
  echo "============================"
  exit 0
fi

echo "=== Project Health Check ==="
bash tools/check-douyin-vworld-project.sh --mode auto
echo "============================"

exit 0
