# Skills Setup

The main OpenWrt skill lives in your project repo:
  ~/projects/openwrt-wn573hx3-project/docs/openwrt_skills.md

To make it available to OpenClaw, create a symlink:

```bash
mkdir -p ~/.openclaw/workspace/skills/openwrt
ln -sf ~/projects/openwrt-wn573hx3-project/docs/openwrt_skills.md \
       ~/.openclaw/workspace/skills/openwrt/SKILL.md
```

This way:
- You edit the skill in your project repo (via Cursor).
- OpenClaw automatically picks it up via the symlink.
- Git tracks all changes in the project repo.
