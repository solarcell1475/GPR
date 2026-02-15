#!/usr/bin/env bash
# tools/run_on_ap.sh — Execute a command on the AX3000 AP via SSH
# Usage: ./tools/run_on_ap.sh "uci show wireless"
#        AP_IP=10.0.0.1 ./tools/run_on_ap.sh "wifi reload"

set -euo pipefail

AP_IP="${AP_IP:-192.168.1.1}"
AP_USER="${AP_USER:-root}"
SSH_TIMEOUT="${SSH_TIMEOUT:-15}"

if [ $# -eq 0 ]; then
  echo "Usage: $0 <command>"
  echo "  AP_IP=$AP_IP  AP_USER=$AP_USER  SSH_TIMEOUT=${SSH_TIMEOUT}s"
  echo ""
  echo "Examples:"
  echo "  $0 \"uci show wireless\""
  echo "  $0 \"wifi reload\""
  echo "  $0 \"service cloudwrt-agent status\""
  exit 1
fi

CMD="$*"

echo ">>> SSH to ${AP_USER}@${AP_IP} (timeout ${SSH_TIMEOUT}s)"
echo ">>> Running: ${CMD}"
echo "---"

ssh -o StrictHostKeyChecking=no \
    -o UserKnownHostsFile=/dev/null \
    -o ConnectTimeout="${SSH_TIMEOUT}" \
    -o LogLevel=ERROR \
    "${AP_USER}@${AP_IP}" "${CMD}"

EXIT_CODE=$?
echo "---"
echo ">>> Exit code: ${EXIT_CODE}"
exit ${EXIT_CODE}
