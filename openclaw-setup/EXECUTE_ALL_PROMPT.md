# Execute All Setup - Instructions

This document provides the complete execution flow for setting up OpenClaw as a self-evolving, overnight-working super assistant.

## Prerequisites

- Ubuntu 22.04 server/NUC
- User: `solarstatiion`
- sudo access
- Internet connectivity

## Execution Order

Follow these steps in order:

### Step 1: Server Setup

1. Upload `setup_openclaw_on_server.sh` to your server
2. Make it executable: `chmod +x setup_openclaw_on_server.sh`
3. Run: `bash setup_openclaw_on_server.sh`
4. Verify: `systemctl --user status openclaw.service`

### Step 2: Skills Installation

1. Run: `bash install_skills.sh`
2. Merge `skills_config.json` into `~/.openclaw/openclaw.json`
3. Restart OpenClaw: `openclaw gateway restart`
4. Verify skills are loaded

### Step 3: Heartbeat Configuration

1. Copy `HEARTBEAT.md` to `~/.openclaw/workspace/HEARTBEAT.md`
2. Merge `heartbeat_config.json` into `~/.openclaw/openclaw.json`
3. Restart OpenClaw: `openclaw gateway restart`
4. Wait 30 minutes and check logs for heartbeat execution

### Step 4: Nightly Cron Job

1. Make `nightly_self_evolve.sh` executable: `chmod +x nightly_self_evolve.sh`
2. Add cron job: `crontab -e` and add the provided cron line
3. Or use `cron.json` alternative method
4. Test manually: `bash nightly_self_evolve.sh`
5. Verify cron: `crontab -l | grep nightly`

### Step 5: Capability Evolver Notes

1. Create directory: `mkdir -p ~/.openclaw/workspace/skills/capability-evolver`
2. Copy `SKILL_NOTES.md` to `~/.openclaw/workspace/skills/capability-evolver/SKILL_NOTES.md`
3. Verify file exists

### Step 6: Cursor Background Agent

1. Open Cursor IDE
2. Start Background Agent
3. Copy prompt from `CURSOR_BG_AGENT_PROMPT_FINAL.md`
4. Customize placeholders
5. Start agent session

## Verification Checklist

After completing all steps:

- [ ] OpenClaw service is running: `systemctl --user status openclaw.service`
- [ ] Skills are installed: `ls ~/.openclaw/workspace/skills/`
- [ ] Skills are enabled in config: `openclaw config get skills.enabled`
- [ ] Heartbeat is configured: `openclaw config get automation.heartbeat`
- [ ] Cron job is scheduled: `crontab -l | grep nightly`
- [ ] SKILL_NOTES.md is in place: `ls ~/.openclaw/workspace/skills/capability-evolver/SKILL_NOTES.md`
- [ ] Gateway is accessible: `curl http://127.0.0.1:18789/api/health`

## Troubleshooting

### Service won't start
- Check logs: `journalctl --user -u openclaw.service -n 50`
- Verify config: `openclaw config validate`
- Check permissions: `ls -la ~/.openclaw/`

### Skills not loading
- Verify installation: `ls ~/.openclaw/workspace/skills/`
- Check config: `openclaw config get skills.enabled`
- Review logs for errors

### Heartbeat not running
- Verify config: `openclaw config get automation.heartbeat`
- Check HEARTBEAT.md exists: `ls ~/.openclaw/workspace/HEARTBEAT.md`
- Wait 30 minutes and check logs

### Cron job not executing
- Verify cron syntax: `crontab -l`
- Check script permissions: `ls -l nightly_self_evolve.sh`
- Test manually: `bash nightly_self_evolve.sh`
- Check logs: `tail -f ~/.openclaw/logs/nightly-evolve.log`

## Support

For issues:
1. Check logs first
2. Verify all files are in correct locations
3. Review configuration files
4. Test components individually
