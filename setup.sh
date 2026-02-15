#!/usr/bin/env bash
# setup.sh — Bootstrap the entire OpenWrt + OpenClaw project structure
# Run this ONCE on your MSI Ubuntu machine.
# Usage: bash setup.sh

set -euo pipefail

PROJECT_DIR="${HOME}/projects/openwrt-wn573hx3-project"
OPENCLAW_DIR="${HOME}/.openclaw"
WORKSPACE_DIR="${OPENCLAW_DIR}/workspace"

echo "============================================"
echo "  OpenWrt + OpenClaw Project Setup"
echo "============================================"
echo ""

# --- 1. Create project directory structure ---
echo "▸ Creating project directory structure..."
mkdir -p "${PROJECT_DIR}"/{firmware/{build-config,patches,scripts},configs/scenarios,cloudwrt/{templates,scripts,agent},tools,tests,docs,reference}
echo "  Done."

# --- 2. Create OpenClaw workspace structure ---
echo "▸ Creating OpenClaw workspace structure..."
mkdir -p "${WORKSPACE_DIR}"/{skills/openwrt,memory}
mkdir -p "${OPENCLAW_DIR}/credentials"
chmod 700 "${OPENCLAW_DIR}/credentials"
echo "  Done."

# --- 3. Symlink SKILL.md ---
echo "▸ Linking SKILL.md from project repo to OpenClaw workspace..."
if [ -f "${PROJECT_DIR}/docs/openwrt_skills.md" ]; then
  ln -sf "${PROJECT_DIR}/docs/openwrt_skills.md" "${WORKSPACE_DIR}/skills/openwrt/SKILL.md"
  echo "  Linked: docs/openwrt_skills.md → skills/openwrt/SKILL.md"
else
  echo "  ⚠ docs/openwrt_skills.md not found yet. Place it there, then re-run or manually symlink."
fi

# --- 4. Copy workspace config files (SOUL.md, USER.md, TOOLS.md, HEARTBEAT.md) ---
echo "▸ Checking workspace config files..."
for f in SOUL.md USER.md TOOLS.md HEARTBEAT.md; do
  if [ -f "${PROJECT_DIR}/openclaw/${f}" ] && [ ! -f "${WORKSPACE_DIR}/${f}" ]; then
    cp "${PROJECT_DIR}/openclaw/${f}" "${WORKSPACE_DIR}/${f}"
    echo "  Copied: ${f}"
  elif [ -f "${WORKSPACE_DIR}/${f}" ]; then
    echo "  Exists: ${f} (skipped)"
  else
    echo "  ⚠ ${f} not found in openclaw/ — you'll need to create it."
  fi
done

# --- 5. Copy openclaw.json if not exists ---
echo "▸ Checking openclaw.json..."
if [ -f "${PROJECT_DIR}/openclaw/openclaw.json" ] && [ ! -f "${OPENCLAW_DIR}/openclaw.json" ]; then
  cp "${PROJECT_DIR}/openclaw/openclaw.json" "${OPENCLAW_DIR}/openclaw.json"
  chmod 600 "${OPENCLAW_DIR}/openclaw.json"
  echo "  Copied and secured: openclaw.json"
elif [ -f "${OPENCLAW_DIR}/openclaw.json" ]; then
  echo "  Exists: openclaw.json (skipped — merge manually if needed)"
else
  echo "  ⚠ openclaw.json not found in openclaw/ — copy it manually."
fi

# --- 6. Make scripts executable ---
echo "▸ Setting executable permissions on scripts..."
chmod +x "${PROJECT_DIR}/tools/"*.sh 2>/dev/null || true
chmod +x "${PROJECT_DIR}/tests/"*.sh 2>/dev/null || true
chmod +x "${PROJECT_DIR}/firmware/scripts/"*.sh 2>/dev/null || true
echo "  Done."

# --- 7. Init git repo ---
echo "▸ Initialising git repo..."
cd "${PROJECT_DIR}"
if [ ! -d .git ]; then
  git init
  cat > .gitignore << 'GITIGNORE'
# Secrets
.env
*.key
*.pem
credentials/

# Build artifacts
bin/
build_dir/
staging_dir/
tmp/

# OS
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/
*.swp
GITIGNORE
  git add -A
  git commit -m "Initial project scaffold for WL-WN573HX3 OpenWrt + CloudWRT"
  echo "  Git repo initialised with initial commit."
else
  echo "  Git repo already exists (skipped)."
fi

echo ""
echo "============================================"
echo "  Setup Complete!"
echo "============================================"
echo ""
echo "Next steps:"
echo "  1. Place your openwrt_skills.md in: ${PROJECT_DIR}/docs/"
echo "  2. Edit ${OPENCLAW_DIR}/openclaw.json — replace all \${...} placeholders"
echo "  3. Add API keys to ${OPENCLAW_DIR}/credentials/"
echo "  4. Edit ${WORKSPACE_DIR}/USER.md — fill in your actual IPs and setup details"
echo "  5. Restart OpenClaw: openclaw gateway restart"
echo "  6. Test via WhatsApp: send '/ap status' or 'check AP health'"
echo ""
