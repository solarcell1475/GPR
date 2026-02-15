#!/usr/bin/env bash
# tests/test-ap-connectivity.sh — Verify AP is reachable and basic services are up
# Usage: ./tests/test-ap-connectivity.sh [AP_IP]

set -euo pipefail

AP_IP="${1:-${AP_IP:-192.168.1.1}}"
PASS=0
FAIL=0

check() {
  local desc="$1"
  shift
  if "$@" > /dev/null 2>&1; then
    echo "  ✅ ${desc}"
    ((PASS++))
  else
    echo "  ❌ ${desc}"
    ((FAIL++))
  fi
}

echo "=== AP Connectivity Test — ${AP_IP} ==="
echo ""

echo "▸ Network"
check "Ping AP" ping -c 2 -W 3 "${AP_IP}"
check "SSH port open" bash -c "echo > /dev/tcp/${AP_IP}/22" 2>/dev/null || check "SSH port open (nc)" nc -z -w3 "${AP_IP}" 22
check "HTTP/LuCI port open" bash -c "echo > /dev/tcp/${AP_IP}/80" 2>/dev/null || check "HTTP port open (nc)" nc -z -w3 "${AP_IP}" 80

echo ""
echo "▸ SSH Commands"
check "SSH login works" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 root@"${AP_IP}" "echo ok"
check "OpenWrt release file exists" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 root@"${AP_IP}" "test -f /etc/openwrt_release"
check "WiFi radio0 up" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 root@"${AP_IP}" "iwinfo wlan0 info | grep -q ESSID"
check "WiFi radio1 up" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 root@"${AP_IP}" "iwinfo wlan1 info | grep -q ESSID"

echo ""
echo "▸ CloudWRT Agent"
check "cloudwrt-agent installed" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 root@"${AP_IP}" "which cloudwrt-agent || opkg list-installed | grep -q cloudwrt"
check "cloudwrt-agent running" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 root@"${AP_IP}" "service cloudwrt-agent status 2>/dev/null | grep -qi running"

echo ""
echo "▸ Internet from AP"
check "AP can reach internet" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 root@"${AP_IP}" "ping -c 2 -W 3 8.8.8.8"
check "AP DNS works" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=10 root@"${AP_IP}" "nslookup cloudwrt.com"

echo ""
echo "=== Results: ${PASS} passed, ${FAIL} failed ==="
[ ${FAIL} -eq 0 ] && echo "All tests passed! 🎉" || echo "Some tests failed. Review above."
exit ${FAIL}
