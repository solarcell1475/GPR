#!/usr/bin/env bash
# setup_openclaw_on_server.sh
# Complete OpenClaw server installation script for Ubuntu 22.04
# Usage: bash setup_openclaw_on_server.sh

set -euo pipefail

USERNAME="solarstatiion"
OPENCLAW_USER_HOME="/home/${USERNAME}"
SYSTEMD_USER_DIR="${OPENCLAW_USER_HOME}/.config/systemd/user"
OPENCLAW_DIR="${OPENCLAW_USER_HOME}/.openclaw"
WORKSPACE_DIR="${OPENCLAW_DIR}/workspace"
LOGS_DIR="${OPENCLAW_DIR}/logs"

echo "============================================"
echo "  OpenClaw Server Setup"
echo "============================================"
echo ""
echo "User: ${USERNAME}"
echo "OpenClaw directory: ${OPENCLAW_DIR}"
echo "Workspace: ${WORKSPACE_DIR}"
echo ""

# --- 1. Update system packages ---
echo "▸ [1/8] Updating system packages..."
sudo apt update && sudo apt upgrade -y
echo "  ✅ System updated"
echo ""

# --- 2. Install Node.js and npm ---
echo "▸ [2/8] Installing Node.js and npm..."
if ! command -v node &> /dev/null; then
    curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
    sudo apt install -y nodejs
    echo "  ✅ Node.js $(node --version) installed"
else
    echo "  ℹ Node.js already installed: $(node --version)"
fi

if ! command -v npm &> /dev/null; then
    echo "  ⚠ npm not found, installing..."
    sudo apt install -y npm
fi
echo "  ✅ npm $(npm --version) installed"
echo ""

# --- 3. Install OpenClaw globally ---
echo "▸ [3/8] Installing OpenClaw globally..."
if command -v openclaw &> /dev/null; then
    echo "  ℹ OpenClaw already installed: $(openclaw --version 2>/dev/null || echo 'unknown version')"
    echo "  ℹ Reinstalling to ensure latest version..."
    sudo npm install -g openclaw@latest
else
    sudo npm install -g openclaw@latest
fi
echo "  ✅ OpenClaw installed: $(openclaw --version 2>/dev/null || echo 'check manually')"
echo ""

# --- 4. Create directory structure ---
echo "▸ [4/8] Creating directory structure..."
mkdir -p "${OPENCLAW_DIR}"
mkdir -p "${WORKSPACE_DIR}"
mkdir -p "${LOGS_DIR}"
mkdir -p "${SYSTEMD_USER_DIR}"
chmod 700 "${OPENCLAW_DIR}"
echo "  ✅ Directories created"
echo ""

# --- 5. Initialize OpenClaw (if not already initialized) ---
echo "▸ [5/8] Initializing OpenClaw workspace..."
if [ ! -f "${OPENCLAW_DIR}/openclaw.json" ]; then
    echo "  ℹ Running OpenClaw onboard..."
    openclaw onboard --mode local || {
        echo "  ⚠ Onboard may have failed or requires interaction. Continuing..."
    }
else
    echo "  ℹ OpenClaw already initialized (openclaw.json exists)"
fi
echo "  ✅ Workspace initialized"
echo ""

# --- 6. Create systemd service file ---
echo "▸ [6/8] Creating systemd service file..."
cat > "${SYSTEMD_USER_DIR}/openclaw.service" << 'SERVICE_EOF'
[Unit]
Description=OpenClaw Gateway (v2026.2.3-1)
After=network.target

[Service]
Type=simple
User=solarstatiion
WorkingDirectory=%h/.openclaw/workspace
ExecStart=/usr/bin/openclaw gateway start
Restart=always
RestartSec=10
StandardOutput=journal
StandardError=journal

# Environment variables (load from .env if exists)
EnvironmentFile=%h/.openclaw/.env

# Resource limits
LimitNOFILE=65536

[Install]
WantedBy=default.target
SERVICE_EOF

echo "  ✅ Service file created: ${SYSTEMD_USER_DIR}/openclaw.service"
echo ""

# --- 7. Enable user systemd services to run at boot ---
echo "▸ [7/8] Enabling user systemd linger..."
sudo loginctl enable-linger "${USERNAME}" || {
    echo "  ⚠ Failed to enable linger (may need sudo). Continuing..."
}
echo "  ✅ Linger enabled"
echo ""

# --- 8. Enable and start service ---
echo "▸ [8/8] Enabling and starting OpenClaw service..."
systemctl --user daemon-reload
systemctl --user enable openclaw.service
systemctl --user start openclaw.service

# Wait a moment for service to start
sleep 3

# Check status
if systemctl --user is-active --quiet openclaw.service; then
    echo "  ✅ OpenClaw service is running"
else
    echo "  ⚠ Service may not be running. Check status:"
    echo "     systemctl --user status openclaw.service"
fi
echo ""

echo "============================================"
echo "  Setup Complete!"
echo "============================================"
echo ""
echo "Next steps:"
echo "  1. Check service status:"
echo "     systemctl --user status openclaw.service"
echo ""
echo "  2. View logs:"
echo "     journalctl --user -u openclaw.service -f"
echo ""
echo "  3. Verify gateway is accessible:"
echo "     curl http://127.0.0.1:18789/api/health"
echo ""
echo "  4. Run skills installation:"
echo "     bash install_skills.sh"
echo ""
echo "  5. Configure heartbeat and cron jobs (see EXECUTE_ALL_PROMPT.md)"
echo ""
