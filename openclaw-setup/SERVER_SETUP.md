# Server Setup Instructions

This document describes how to install and configure OpenClaw as a long-lived systemd service on Ubuntu 22.04.

## Prerequisites

- Ubuntu 22.04 LTS
- User account: `solarstatiion`
- sudo access
- Internet connectivity

## Installation Steps

1. **Update system packages**
   ```bash
   sudo apt update && sudo apt upgrade -y
   ```

2. **Install Node.js and npm**
   ```bash
   curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
   sudo apt install -y nodejs
   ```

3. **Install OpenClaw globally**
   ```bash
   npm install -g openclaw@latest
   ```

4. **Verify installation**
   ```bash
   openclaw --version
   ```

5. **Initialize OpenClaw workspace**
   ```bash
   openclaw onboard --mode local
   ```

6. **Create systemd service**
   - Service file location: `~/.config/systemd/user/openclaw.service`
   - Service will run as user `solarstatiion`
   - Working directory: `~/.openclaw/workspace`
   - Auto-restart on failure

7. **Enable and start service**
   ```bash
   systemctl --user enable openclaw.service
   systemctl --user start openclaw.service
   ```

8. **Enable user systemd services to run at boot**
   ```bash
   sudo loginctl enable-linger solarstatiion
   ```

## Service Configuration

The systemd service will:
- Start OpenClaw gateway on boot
- Restart automatically on failure
- Run in user context (no root required)
- Log to systemd journal

## Verification

Check service status:
```bash
systemctl --user status openclaw.service
```

View logs:
```bash
journalctl --user -u openclaw.service -f
```

## Next Steps

After server setup, proceed to:
- Skills installation (see `SKILLS_SETUP.md`)
- Heartbeat configuration (see `HEARTBEAT.md`)
- Cron job setup (see `CRON_CONFIG.md`)
