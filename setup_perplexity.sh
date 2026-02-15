#!/bin/bash
# Setup Perplexity API integration for OpenClaw

set -euo pipefail

echo "🔧 Setting up Perplexity API for OpenClaw"
echo "=========================================="
echo ""

# Check environment variables
echo "[1] Checking environment variables..."
if [ -z "${PPLX_API_KEY:-}" ]; then
    echo "   ❌ PPLX_API_KEY not set"
    echo ""
    echo "   Please set it with:"
    echo "   export PPLX_API_KEY='your-perplexity-api-key-here'"
    echo "   export PPLX_BASE_URL='https://api.perplexity.ai'"
    echo ""
    read -p "   Set it now? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        read -p "   Enter your Perplexity API key: " api_key
        export PPLX_API_KEY="$api_key"
        export PPLX_BASE_URL="https://api.perplexity.ai"
        echo "   ✅ Environment variables set for this session"
        echo "   ⚠️  Add to ~/.bashrc for persistence:"
        echo "      echo 'export PPLX_API_KEY=\"...\"' >> ~/.bashrc"
        echo "      echo 'export PPLX_BASE_URL=\"https://api.perplexity.ai\"' >> ~/.bashrc"
    else
        echo "   Please set PPLX_API_KEY before continuing"
        exit 1
    fi
else
    echo "   ✅ PPLX_API_KEY is set"
fi

if [ -z "${PPLX_BASE_URL:-}" ]; then
    export PPLX_BASE_URL="https://api.perplexity.ai"
    echo "   ✅ PPLX_BASE_URL set to default: $PPLX_BASE_URL"
else
    echo "   ✅ PPLX_BASE_URL: $PPLX_BASE_URL"
fi

# Find OpenClaw tools directory
echo ""
echo "[2] Locating OpenClaw tools directory..."
OPENCLAW_TOOLS_DIR=""
if [ -d ~/.openclaw/tools ]; then
    OPENCLAW_TOOLS_DIR="$HOME/.openclaw/tools"
elif [ -d ~/.openclaw/workspace/tools ]; then
    OPENCLAW_TOOLS_DIR="$HOME/.openclaw/workspace/tools"
else
    # Create it
    OPENCLAW_TOOLS_DIR="$HOME/.openclaw/tools"
    mkdir -p "$OPENCLAW_TOOLS_DIR"
    echo "   Created: $OPENCLAW_TOOLS_DIR"
fi

echo "   ✅ Tools directory: $OPENCLAW_TOOLS_DIR"

# Copy tool definition
echo ""
echo "[3] Installing Perplexity tool..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOOL_FILE="$SCRIPT_DIR/tools/perplexity.yaml"

if [ -f "$TOOL_FILE" ]; then
    cp "$TOOL_FILE" "$OPENCLAW_TOOLS_DIR/perplexity.yaml"
    echo "   ✅ Installed: $OPENCLAW_TOOLS_DIR/perplexity.yaml"
else
    echo "   ⚠️  Tool file not found: $TOOL_FILE"
    echo "   Creating directly in OpenClaw tools directory..."
    cat > "$OPENCLAW_TOOLS_DIR/perplexity.yaml" << 'EOF'
tools:
  - name: perplexity_answer
    description: >
      Call Perplexity's chat completion API (e.g. sonar-pro) to answer a question.
      Uses $PPLX_BASE_URL/chat/completions and returns the assistant message content.
    input_schema:
      type: object
      properties:
        question:
          type: string
          description: The user question or task to send to Perplexity.
        system_prompt:
          type: string
          description: Optional system instructions for Perplexity.
          default: "You are a helpful AI assistant that answers concisely."
        model:
          type: string
          description: Perplexity model name (e.g. sonar-pro, sonar-reasoning-pro).
          default: "sonar-pro"
        temperature:
          type: number
          description: Sampling temperature between 0.0 and 1.0.
          default: 0.2
        max_tokens:
          type: integer
          description: Maximum completion tokens to generate.
          default: 1024
      required:
        - question
    action:
      type: http
      method: POST
      url: "{{env.PPLX_BASE_URL}}/chat/completions"
      headers:
        Authorization: "Bearer {{env.PPLX_API_KEY}}"
        Content-Type: "application/json"
      body:
        model: "{{model}}"
        messages:
          - role: system
            content: "{{system_prompt}}"
          - role: user
            content: "{{question}}"
        temperature: "{{temperature}}"
        max_tokens: "{{max_tokens}}"
      response:
        type: json
        extract: choices[0].message.content
EOF
    echo "   ✅ Created: $OPENCLAW_TOOLS_DIR/perplexity.yaml"
fi

# Test connection
echo ""
echo "[4] Testing Perplexity API connection..."
if command -v python3 &> /dev/null; then
    if python3 "$SCRIPT_DIR/test_perplexity.py" 2>&1; then
        echo "   ✅ Perplexity API test passed!"
    else
        echo "   ⚠️  Test failed, but tool is installed"
        echo "   Check your API key and network connection"
    fi
else
    echo "   ⚠️  Python3 not found, skipping test"
    echo "   Run manually: python3 test_perplexity.py"
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "📝 Next steps:"
echo "   1. Ensure PPLX_API_KEY is set in your environment"
echo "   2. Restart OpenClaw gateway if running"
echo "   3. The 'perplexity_answer' tool is now available"
echo ""
echo "🧪 Test the tool:"
echo "   python3 test_perplexity.py"
echo ""
