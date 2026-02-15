# Execution Checklist

Follow these steps in order to complete the OpenClaw self-evolving assistant setup.

## Prerequisites

- [ ] Ubuntu 22.04 server/NUC
- [ ] User account: `solarstatiion`
- [ ] sudo access
- [ ] Internet connectivity

## Step 1: Server Setup

- [ ] Upload `setup_openclaw_on_server.sh` to your server
- [ ] Make executable: `chmod +x setup_openclaw_on_server.sh`
- [ ] Run: `bash setup_openclaw_on_server.sh`
- [ ] Verify service: `systemctl --user status openclaw.service`
- [ ] Check logs: `journalctl --user -u openclaw.service -f`
- [ ] Test gateway: `curl http://127.0.0.1:18789/api/health`

## Step 2: Skills Installation

- [ ] Run: `bash install_skills.sh`
- [ ] Verify skills installed: `ls ~/.openclaw/workspace/skills/`
- [ ] Merge `skills_config.json` into `~/.openclaw/openclaw.json`
- [ ] Restart OpenClaw: `systemctl --user restart openclaw.service`
- [ ] Verify skills loaded: `journalctl --user -u openclaw.service | grep -i skill`

## Step 3: Heartbeat Configuration

- [ ] Copy `HEARTBEAT.md` to `~/.openclaw/workspace/HEARTBEAT.md`
- [ ] Merge `heartbeat_config.json` into `~/.openclaw/openclaw.json`
- [ ] Restart OpenClaw: `systemctl --user restart openclaw.service`
- [ ] Verify config: `openclaw config get automation.heartbeat`
- [ ] Wait 30 minutes and check logs for heartbeat execution

## Step 4: Nightly Cron Job

- [ ] Make script executable: `chmod +x nightly_self_evolve.sh`
- [ ] Test manually: `bash nightly_self_evolve.sh`
- [ ] Add cron job: `crontab -e` and add:
  ```
  0 2 * * * /home/solarstatiion/Documents/moltbot/openclaw-setup/nightly_self_evolve.sh >> ~/.openclaw/logs/nightly-evolve.log 2>&1
  ```
- [ ] Verify cron: `crontab -l | grep nightly`
- [ ] Or use `cron.json` alternative method (if supported)

## Step 5: Capability Evolver Notes

- [ ] Create directory: `mkdir -p ~/.openclaw/workspace/skills/capability-evolver`
- [ ] Copy `SKILL_NOTES.md` to `~/.openclaw/workspace/skills/capability-evolver/SKILL_NOTES.md`
- [ ] Verify file exists: `ls ~/.openclaw/workspace/skills/capability-evolver/SKILL_NOTES.md`

## Step 6: Cursor Background Agent

- [ ] Open Cursor IDE
- [ ] Start Background Agent (Cmd/Ctrl + Shift + P → "Background Agent")
- [ ] Copy prompt from `CURSOR_BG_AGENT_PROMPT_FINAL.md`
- [ ] Customize placeholders (project directories, session goals)
- [ ] Start agent session
- [ ] Monitor progress logs

## Final Verification

- [ ] OpenClaw service running: `systemctl --user status openclaw.service`
- [ ] Skills installed: `ls ~/.openclaw/workspace/skills/`
- [ ] Skills enabled: `openclaw config get skills.enabled`
- [ ] Heartbeat configured: `openclaw config get automation.heartbeat`
- [ ] Cron job scheduled: `crontab -l | grep nightly`
- [ ] SKILL_NOTES.md in place: `ls ~/.openclaw/workspace/skills/capability-evolver/SKILL_NOTES.md`
- [ ] Gateway accessible: `curl http://127.0.0.1:18789/api/health`
- [ ] Logs directory exists: `ls ~/.openclaw/logs/`

## Troubleshooting

If any step fails:

1. **Service won't start**
   - Check logs: `journalctl --user -u openclaw.service -n 50`
   - Verify config: `openclaw config validate`
   - Check permissions: `ls -la ~/.openclaw/`

2. **Skills not loading**
   - Verify installation: `ls ~/.openclaw/workspace/skills/`
   - Check config: `openclaw config get skills.enabled`
   - Review logs for errors

3. **Heartbeat not running**
   - Verify config: `openclaw config get automation.heartbeat`
   - Check HEARTBEAT.md exists: `ls ~/.openclaw/workspace/HEARTBEAT.md`
   - Wait 30 minutes and check logs

4. **Cron job not executing**
   - Verify cron syntax: `crontab -l`
   - Check script permissions: `ls -l nightly_self_evolve.sh`
   - Test manually: `bash nightly_self_evolve.sh`
   - Check logs: `tail -f ~/.openclaw/logs/nightly-evolve.log`

## Next Steps After Setup

1. Monitor nightly evolution logs: `tail -f ~/.openclaw/logs/nightly-evolve.log`
2. Review evolution suggestions and implement manually if needed
3. Customize HEARTBEAT.md with your specific monitoring needs
4. Adjust cron schedule if 02:00 doesn't work for your timezone
5. Set up additional OpenClaw channels (WhatsApp, etc.) if needed

## Support

For issues:
1. Check logs first
2. Verify all files are in correct locations
3. Review configuration files
4. Test components individually
5. Consult OpenClaw documentation: `openclaw --help`
