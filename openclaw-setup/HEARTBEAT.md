# HEARTBEAT.md — Background Health Checks

This file defines periodic tasks that OpenClaw will execute every 30 minutes to monitor system health and perform background maintenance.

## Configuration

The heartbeat automation is configured in `~/.openclaw/openclaw.json`:

```json
{
  "automation": {
    "heartbeat": {
      "enabled": true,
      "every": "30m",
      "file": "HEARTBEAT.md"
    }
  }
}
```

## Tasks (Every 30 Minutes)

### 1. System Health Check
- Check OpenClaw gateway status
- Verify systemd service is running
- Check disk space usage
- Monitor memory usage

### 2. Skills Status
- Verify all enabled skills are loaded
- Check for skill errors in logs
- Validate skill configurations

### 3. Connectivity Check
- Test gateway API endpoint
- Verify WhatsApp channel connectivity (if enabled)
- Check network connectivity

### 4. Log Rotation
- Check log file sizes
- Rotate logs if needed
- Clean up old log files (>30 days)

## Alert Conditions

The heartbeat should alert (via configured channels) if:
- Gateway service is down
- Disk space < 10%
- Memory usage > 90%
- Skills fail to load
- API endpoint unreachable

## Format

Tasks should be written in natural language. OpenClaw will interpret and execute them automatically.

Example:
```
Check if the OpenClaw gateway is running and healthy.
If not, restart the service and log the incident.
```

## Customization

Add your own periodic tasks below. They will be executed every 30 minutes automatically.
