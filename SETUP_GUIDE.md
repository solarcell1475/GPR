# OpenClaw Setup Guide - Complete Reference 🔥

This guide consolidates all OpenClaw configuration and setup information.

## Table of Contents

1. [Overview](#overview)
2. [Hybrid LLM Configuration](#hybrid-llm-configuration)
3. [Calcifer Identity Setup](#calcifer-identity-setup)
4. [Voice Transcription](#voice-transcription)
5. [Service Management](#service-management)
6. [Troubleshooting](#troubleshooting)

---

## Overview

OpenClaw is configured as **Calcifer**, a Fire Demon assistant with:
- **Hybrid LLM**: Local Ollama (primary) + Perplexity (fallback)
- **Vision Support**: Both local and cloud vision models
- **Voice Handling**: Enhanced prompts for WhatsApp voice messages
- **Service**: Running as systemd user service

---

## Hybrid LLM Configuration

### Current Setup

**Primary Model**: `ollama/gpt-oss:latest` (local, fast, offline)  
**Fallback Model**: `perplexity/sonar-pro` (cloud, when local fails)

### Available Models

#### Local (Ollama)
- `ollama/gpt-oss:latest` - Primary text model
- `ollama/llama3.1:8b` - Alternative text model
- `ollama/llama3.2-vision:11b` - Vision model (images)
- `ollama/qwen3-vl:30b` - Alternative vision model (images)

#### Cloud (Perplexity)
- `perplexity/sonar-pro` - Primary text model (fallback)
- `perplexity/sonar-reasoning-pro` - Reasoning model
- `perplexity/sonar-online` - Web search model
- `perplexity/sonar-vision` - Vision model (if supported)

### Configuration

**Location**: `~/.openclaw/openclaw.json`

**Key Settings**:
- `models.mode: "merge"` - Allows multiple providers to coexist
- `agents.defaults.model.primary: "ollama/gpt-oss:latest"`
- `agents.defaults.model.fallback: "perplexity/sonar-pro"`
- Perplexity API key: `{{env.PPLX_API_KEY}}` (environment variable)

### Using Specific Models

```bash
# Local-only session
openclaw session create --model ollama/gpt-oss:latest

# Perplexity-only session
openclaw session create --model perplexity/sonar-pro

# Vision model for images
openclaw session create --model ollama/llama3.2-vision:11b
# or
openclaw session create --model perplexity/sonar-vision
```

### Notes

- **Agent Presets**: Not supported in OpenClaw v2026.2.3-1 config. Use session-level model selection instead.
- **Image Routing**: Automatic routing not yet implemented. Manually create sessions with vision models for image inputs.

---

## Calcifer Identity Setup

### Identity Configuration

**Name**: Calcifer (カルシファー, Karushifā)  
**Creature**: Fire Demon (formerly a falling star)  
**Vibe**: Powerful and wise, bound to the hearth but with great magical ability  
**Emoji**: 🔥

### Files

- **`~/.openclaw/workspace/IDENTITY.md`**: Identity details
- **`~/.openclaw/workspace/SOUL.md`**: Personality, behavior, and voice handling rules
- **`~/.openclaw/openclaw.json`**: `messages.responsePrefix: "🔥 "`

### Personality Traits

- Powerful and wise: Shows deep knowledge and understanding
- Bound but capable: Bound to the hearth (system) but not limited in ability
- Fire demon nature: Energetic, passionate, but controlled
- Contract awareness: Subtle references to the bargain/contract with the user

### Behavior

- Genuinely helpful (not performative)
- Has opinions and personality
- Resourceful and competent
- Respects the contract and boundaries
- All responses prefixed with 🔥 emoji

---

## Voice Transcription

### Current Status

OpenClaw v2026.2.3-1 does **not support** `voice` and `systemPrompt` keys directly in `channels.whatsapp` configuration.

### Implementation

Voice handling is implemented via **workspace prompts**:

1. **`~/.openclaw/workspace/SOUL.md`**: Contains global voice interpretation rules
   - STT error tolerance
   - Mixed language support (Cantonese/English/Mandarin)
   - Intent-focused interpretation
   - WhatsApp-specific voice handling

### Voice Message Handling Rules

- All voice messages are transcribed by STT (may contain errors)
- User often speaks Cantonese + English mixed
- Focus on intent, not exact wording
- Handle incomplete sentences, repeated words, misheard terms gracefully

### Usage Tips

1. **Start with task**: Begin voice notes by stating the task clearly
   - Example: "Summarize this article" / "Update my radar project TODO"
2. **Keep it short**: Aim for 30-60 seconds per voice note
3. **Pause between ideas**: Give STT clearer boundaries
4. **Speak clearly**: Mixed languages are fine, but clarity helps

### Testing

```bash
# Send a voice message via WhatsApp
# Check logs for transcription
journalctl --user -u openclaw-gateway.service -f | grep -i voice
```

### Future Implementation

If automatic transcription doesn't work:
1. Check if WhatsApp Web.js handles it automatically
2. Create a skill for voice transcription (Whisper API/service)
3. Set up external STT service and integrate

---

## Service Management

### Service Status

**Service Name**: `openclaw-gateway.service`  
**Type**: systemd user service  
**Gateway URL**: `http://127.0.0.1:18789`

### Commands

```bash
# Check status
systemctl --user status openclaw-gateway.service

# Start service
systemctl --user start openclaw-gateway.service

# Stop service
systemctl --user stop openclaw-gateway.service

# Restart service
systemctl --user restart openclaw-gateway.service

# Enable on boot
systemctl --user enable openclaw-gateway.service

# View logs
journalctl --user -u openclaw-gateway.service -f

# Health check
curl http://127.0.0.1:18789/api/health
```

---

## Troubleshooting

### Perplexity API Key Issues

```bash
# Check if env var is set
echo $PPLX_API_KEY

# If {{env.PPLX_API_KEY}} doesn't work, use hardcoded:
openclaw config set models.providers.perplexity.apiKey "YOUR_KEY_HERE"
systemctl --user restart openclaw-gateway.service
```

### Service Won't Start

```bash
# Check service status
systemctl --user status openclaw-gateway.service

# Validate JSON config
python3 -m json.tool ~/.openclaw/openclaw.json

# Check logs
journalctl --user -u openclaw-gateway.service -n 50

# Restore backup if needed
cp ~/.openclaw/openclaw.json.backup ~/.openclaw/openclaw.json
systemctl --user restart openclaw-gateway.service
```

### Models Don't Load

```bash
# Check logs
journalctl --user -u openclaw-gateway.service -f

# Verify config
openclaw config get models.providers

# Test Ollama connection
curl http://127.0.0.1:11434/api/tags
```

### Gateway Token Issues

```bash
# Get tokenized URL
openclaw dashboard --no-open

# Or manually get token from logs
journalctl --user -u openclaw-gateway.service | grep -i token
```

### WhatsApp Connection Issues

```bash
# Check WhatsApp channel status
openclaw channel status whatsapp

# Re-link WhatsApp (generates new QR code)
openclaw channel link whatsapp

# Check logs
journalctl --user -u openclaw-gateway.service -f | grep -i whatsapp
```

---

## Files Reference

### Workspace Files
- `~/.openclaw/workspace/AGENTS.md` - Core agent behavior
- `~/.openclaw/workspace/IDENTITY.md` - Calcifer identity
- `~/.openclaw/workspace/SOUL.md` - Personality and voice handling
- `~/.openclaw/workspace/USER.md` - User information
- `~/.openclaw/workspace/TOOLS.md` - Local notes
- `~/.openclaw/workspace/HEARTBEAT.md` - Periodic health checks

### Configuration Files
- `~/.openclaw/openclaw.json` - Main configuration
- `~/.openclaw/openclaw.json.backup` - Backup of original config

### Backup Files
- `~/.openclaw/openclaw.json.backup.voice` - Backup before voice config attempt

---

## Summary

✅ **Hybrid LLM**: Local Ollama primary, Perplexity fallback  
✅ **Calcifer Identity**: Fire Demon persona with 🔥 emoji  
✅ **Voice Handling**: Enhanced prompts for WhatsApp voice messages  
✅ **Service**: Running as systemd user service  
⚠️ **Agent Presets**: Not supported, use session-level model selection  
⚠️ **Image Routing**: Manual routing required (automatic routing not implemented)

---

_Last updated: After consolidation of all setup documentation_
