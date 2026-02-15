# Cron Configuration for Nightly Self-Evolution

This document describes how to set up a nightly cron job that runs OpenClaw's self-evolution process at 02:00 every day.

## Purpose

The nightly self-evolution job:
- Runs in an isolated session
- Uses the `capability-evolver` skill
- Performs safe, incremental improvements
- Logs all changes for audit trail
- Never touches production configs or secrets

## Execution Time

- **Schedule**: Daily at 02:00 (2:00 AM)
- **Timezone**: System timezone (adjust as needed)

## Safety Constraints

The self-evolution process must:
- Never modify `.env` files
- Never touch production configurations
- Never commit secrets or API keys
- Always use isolated sessions
- Log all changes to `~/.openclaw/logs/nightly-evolve.log`

## Cron Job Setup

### Method 1: Using crontab

Add to user crontab:
```bash
crontab -e
```

Add this line:
```
0 2 * * * /home/solarstatiion/Documents/moltbot/openclaw-setup/nightly_self_evolve.sh >> ~/.openclaw/logs/nightly-evolve.log 2>&1
```

### Method 2: Using cron.json (Alternative)

Place `cron.json` in `~/.openclaw/workspace/`:

```json
{
  "jobs": [
    {
      "name": "nightly-self-evolve",
      "schedule": "0 2 * * *",
      "command": "openclaw session create --isolated --skill capability-evolver --prompt \"Perform safe self-evolution: review code, suggest improvements, update documentation. Never touch .env, secrets, or production configs.\"",
      "enabled": true
    }
  ]
}
```

## Script Location

The execution script is located at:
- `/home/solarstatiion/Documents/moltbot/openclaw-setup/nightly_self_evolve.sh`

## Verification

Check if cron job is scheduled:
```bash
crontab -l | grep nightly
```

View execution logs:
```bash
tail -f ~/.openclaw/logs/nightly-evolve.log
```

## Manual Execution

To test the script manually:
```bash
bash /home/solarstatiion/Documents/moltbot/openclaw-setup/nightly_self_evolve.sh
```

## Disabling

To temporarily disable:
```bash
# Comment out the cron line or set enabled: false in cron.json
```

To remove:
```bash
crontab -e  # Remove the line
```
