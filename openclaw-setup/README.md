# OpenClaw Self-Evolving Assistant Setup

Complete setup package for turning OpenClaw into a self-evolving, overnight-working super assistant.

## Quick Start

1. **Server Setup**: Run `setup_openclaw_on_server.sh` on your Ubuntu 22.04 server
2. **Skills Installation**: Run `install_skills.sh`
3. **Configuration**: Follow `EXECUTION_CHECKLIST.md` for complete setup

## Files Overview

### Documentation
- `SERVER_SETUP.md` - Server installation instructions
- `SKILLS_SETUP.md` - Skills installation guide
- `HEARTBEAT.md` - Heartbeat automation configuration
- `CRON_CONFIG.md` - Nightly cron job configuration
- `CAPABILITY_EVOLVER_SKILL_NOTES.md` - Capability evolver safety notes
- `CURSOR_BG_AGENT_PROMPT.md` - Background agent prompt template
- `EXECUTE_ALL_PROMPT.md` - Execution instructions
- `EXECUTION_CHECKLIST.md` - Step-by-step execution checklist

### Scripts
- `setup_openclaw_on_server.sh` - Complete server installation script
- `install_skills.sh` - Skills installation automation
- `nightly_self_evolve.sh` - Nightly self-evolution script

### Configurations
- `openclaw.service` - Systemd service unit file
- `skills_config.json` - Skills configuration snippet
- `heartbeat_config.json` - Heartbeat automation snippet
- `cron.json` - Alternative cron configuration
- `SKILL_NOTES.md` - Capability evolver safety notes

### Final Outputs
- `CURSOR_BG_AGENT_PROMPT_FINAL.md` - Final background agent prompt for Cursor

## Cron Command

To add the nightly self-evolution cron job, run:

```bash
crontab -e
```

Then add this line:

```
0 2 * * * /home/solarstatiion/Documents/moltbot/openclaw-setup/nightly_self_evolve.sh >> ~/.openclaw/logs/nightly-evolve.log 2>&1
```

## Environment Details

- **OS**: Ubuntu 22.04
- **Username**: solarstatiion
- **OpenClaw CLI**: `openclaw`
- **Config Path**: `~/.openclaw/openclaw.json`
- **Workspace**: `~/.openclaw/workspace`

## Next Steps

See `EXECUTION_CHECKLIST.md` for detailed step-by-step instructions.
