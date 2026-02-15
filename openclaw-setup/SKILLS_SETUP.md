# Skills Setup Instructions

This document describes how to install and enable OpenClaw skills for self-evolution and development automation.

## Required Skills

The following skills should be installed:

1. **capability-evolver** - Enables self-evolution capabilities
2. **project-manager** - Manages project structure and files
3. **devlog-writer** - Writes development logs
4. **test-writer** - Generates test code

## Installation Method

Skills are installed via `clawhub` (OpenClaw's skill registry):

```bash
cd ~/.openclaw/workspace
npx clawhub@latest install capability-evolver
npx clawhub@latest install project-manager
npx clawhub@latest install devlog-writer
npx clawhub@latest install test-writer
```

## Configuration

After installation, skills must be enabled in `~/.openclaw/openclaw.json`:

```json
{
  "skills": {
    "enabled": [
      "capability-evolver",
      "project-manager",
      "devlog-writer",
      "test-writer"
    ]
  }
}
```

## Verification

Check installed skills:
```bash
ls -la ~/.openclaw/workspace/skills/
```

Verify skills are loaded:
```bash
openclaw gateway restart
# Check logs for skill loading messages
journalctl --user -u openclaw.service -f
```

## Skill Locations

Skills are installed to:
- `~/.openclaw/workspace/skills/<skill-name>/`

Each skill directory contains:
- `SKILL.md` - Skill definition and instructions
- `package.json` - Skill metadata
- Other skill-specific files

## Capability Evolver Notes

The `capability-evolver` skill requires additional safety notes. See `CAPABILITY_EVOLVER_SKILL_NOTES.md` for details.
