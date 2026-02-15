#!/usr/bin/env bash
# install_skills.sh
# Install OpenClaw skills via clawhub
# Usage: bash install_skills.sh

set -euo pipefail

WORKSPACE_DIR="${HOME}/.openclaw/workspace"
SKILLS_DIR="${WORKSPACE_DIR}/skills"

# Skills to install
SKILLS=(
    "capability-evolver"
    "project-manager"
    "devlog-writer"
    "test-writer"
)

echo "============================================"
echo "  OpenClaw Skills Installation"
echo "============================================"
echo ""
echo "Workspace: ${WORKSPACE_DIR}"
echo "Skills directory: ${SKILLS_DIR}"
echo ""

# Ensure workspace exists
mkdir -p "${WORKSPACE_DIR}"
mkdir -p "${SKILLS_DIR}"

# Change to workspace directory
cd "${WORKSPACE_DIR}"

# Install each skill
for skill in "${SKILLS[@]}"; do
    echo "▸ Installing ${skill}..."
    if npx clawhub@latest install "${skill}" 2>&1; then
        echo "  ✅ ${skill} installed"
    else
        echo "  ⚠ Failed to install ${skill} (may already be installed or network issue)"
    fi
    echo ""
done

echo "============================================"
echo "  Installation Complete"
echo "============================================"
echo ""
echo "Installed skills:"
ls -1 "${SKILLS_DIR}" 2>/dev/null || echo "  (No skills directory found)"
echo ""
echo "Next steps:"
echo "  1. Merge skills_config.json into ~/.openclaw/openclaw.json"
echo "  2. Restart OpenClaw:"
echo "     systemctl --user restart openclaw.service"
echo "  3. Verify skills are loaded:"
echo "     journalctl --user -u openclaw.service | grep -i skill"
echo ""
