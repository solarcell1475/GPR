#!/usr/bin/env bash
# nightly_self_evolve.sh
# Nightly self-evolution script for OpenClaw
# Runs in isolated session with safety constraints
# Usage: bash nightly_self_evolve.sh

set -euo pipefail

OPENCLAW_DIR="${HOME}/.openclaw"
WORKSPACE_DIR="${OPENCLAW_DIR}/workspace"
LOGS_DIR="${OPENCLAW_DIR}/logs"
LOG_FILE="${LOGS_DIR}/nightly-evolve.log"
SESSION_NAME="nightly-evolve-$(date +%Y%m%d-%H%M%S)"

# Ensure logs directory exists
mkdir -p "${LOGS_DIR}"

# Log function
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "${LOG_FILE}"
}

log "============================================"
log "Nightly Self-Evolution Started"
log "Session: ${SESSION_NAME}"
log "============================================"
log ""

# Safety check: Verify OpenClaw is installed
if ! command -v openclaw &> /dev/null; then
    log "ERROR: OpenClaw is not installed!"
    exit 1
fi

# Safety check: Verify gateway is running
if ! systemctl --user is-active --quiet openclaw.service 2>/dev/null; then
    log "WARNING: OpenClaw service is not running. Attempting to start..."
    systemctl --user start openclaw.service || {
        log "ERROR: Failed to start OpenClaw service"
        exit 1
    }
    sleep 5
fi

# Create isolated session for evolution
log "Creating isolated session: ${SESSION_NAME}"

EVOLUTION_PROMPT="Perform safe self-evolution:
1. Review codebase and identify improvements
2. Update documentation where needed
3. Suggest architectural improvements
4. Write development logs for changes

SAFETY CONSTRAINTS (CRITICAL):
- NEVER modify .env files
- NEVER touch files containing secrets (.key, .pem, .secret)
- NEVER modify production configurations
- NEVER commit API keys or credentials
- ALWAYS log all changes
- ALWAYS use isolated sessions

Focus on:
- Code quality improvements
- Documentation updates
- Test coverage
- Error handling improvements
- Performance optimizations (non-security-critical)

Log all changes to: ${LOG_FILE}"

# Execute evolution via OpenClaw CLI
log "Executing evolution prompt..."
if openclaw session create \
    --name "${SESSION_NAME}" \
    --isolated \
    --skill capability-evolver \
    --prompt "${EVOLUTION_PROMPT}" \
    2>&1 | tee -a "${LOG_FILE}"; then
    log "✅ Evolution session completed"
else
    log "⚠ Evolution session may have encountered issues"
fi

log ""
log "============================================"
log "Nightly Self-Evolution Completed"
log "Log file: ${LOG_FILE}"
log "============================================"

# Clean up old logs (keep last 30 days)
find "${LOGS_DIR}" -name "nightly-evolve.log*" -mtime +30 -delete 2>/dev/null || true

exit 0
