#!/usr/bin/env bash
# Stop the fleetlift worker and server.
# Does NOT stop docker-compose services (temporal, postgres, opensandbox).
set -euo pipefail

pkill -f fleetlift-worker 2>/dev/null || true
pkill -f fleetlift-server 2>/dev/null || true
rm -f /tmp/fleetlift-worker.pid /tmp/fleetlift-server.pid
echo "[stop] Worker + server stopped"
