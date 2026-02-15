# Image Routing Implementation Notes

## Current Status

The configuration has been updated with:
- Vision-capable models (Ollama: `llama3.2-vision:11b`, `qwen3-vl:30b`; Perplexity: `sonar-vision`)
- Vision agent preset: `vision-agent`
- Hybrid routing: local primary, Perplexity fallback

## Image Routing Implementation

OpenClaw needs middleware or a skill to detect image attachments and route them to the `vision-agent` preset.

### Option 1: Channel-Level Middleware (Recommended)

Create a middleware that intercepts incoming messages before they reach the agent:

1. **Check for image attachments** in the message payload
2. **If image detected**: Route to `vision-agent` preset
3. **If text-only**: Use default hybrid agent

### Option 2: Skill-Based Routing

Create a skill that:
- Monitors incoming messages
- Detects image media types (JPEG, PNG, etc.)
- Switches agent context to `vision-agent` when images are present

### Implementation Location

The routing logic should be placed in:
- `~/.openclaw/workspace/skills/image-router/` (as a skill)
- Or as channel middleware in the gateway configuration

### Detection Logic

```javascript
// Pseudo-code for image detection
function hasImageAttachment(message) {
  return message.attachments?.some(att => 
    att.type === 'image' || 
    att.mimeType?.startsWith('image/') ||
    att.filename?.match(/\.(jpg|jpeg|png|gif|webp)$/i)
  );
}

if (hasImageAttachment(message)) {
  routeToAgent('vision-agent');
} else {
  routeToAgent('default'); // Uses hybrid: local primary, Perplexity fallback
}
```

## Next Steps

1. Check OpenClaw documentation for middleware/skill creation
2. Implement image detection logic
3. Test with actual image uploads via WhatsApp
4. Verify routing to vision models

## Testing

To test image routing:
1. Send a text message → should use default hybrid (local/Ollama)
2. Send an image via WhatsApp → should route to `vision-agent`
3. Send text + image → should route to `vision-agent`
