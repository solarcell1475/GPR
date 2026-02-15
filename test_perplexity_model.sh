#!/bin/bash
# Test Perplexity Model in OpenClaw

set -euo pipefail

echo "🧪 Testing Perplexity Model in OpenClaw"
echo "========================================"
echo ""

# Check if Perplexity provider is configured
echo "[1] Checking Perplexity provider configuration..."
if openclaw config get models.providers.perplexity > /dev/null 2>&1; then
    echo "   ✅ Perplexity provider found"
    
    # List available models
    echo ""
    echo "[2] Available Perplexity models:"
    openclaw config get models.providers.perplexity.models 2>&1 | python3 -m json.tool 2>/dev/null | grep -E '"id"|"name"' | head -10
    
    echo ""
    echo "[3] Current agent model:"
    openclaw config get agents.defaults.model.primary 2>&1
    
    echo ""
    echo "[4] To switch agent to Perplexity, run:"
    echo "   openclaw config set agents.defaults.model.primary 'perplexity/sonar-pro'"
    echo ""
    echo "   Or use other models:"
    echo "   - perplexity/sonar-pro (general purpose)"
    echo "   - perplexity/sonar-reasoning-pro (complex reasoning)"
    echo "   - perplexity/sonar-online (real-time web search)"
    echo ""
    
    echo "✅ Perplexity models are configured and ready to use!"
else
    echo "   ❌ Perplexity provider not found"
    echo "   Please check the configuration"
    exit 1
fi
