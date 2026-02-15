#!/usr/bin/env python3
"""
Test Perplexity API connectivity
Run this to verify Perplexity integration works before using in OpenClaw
"""

import os
import sys
import requests

BASE_URL = os.getenv("PPLX_BASE_URL", "https://api.perplexity.ai")
API_KEY = os.getenv("PPLX_API_KEY")

if not API_KEY:
    print("❌ Error: PPLX_API_KEY not set", file=sys.stderr)
    print("", file=sys.stderr)
    print("Please set it with:", file=sys.stderr)
    print("  export PPLX_API_KEY='your-api-key-here'", file=sys.stderr)
    print("  export PPLX_BASE_URL='https://api.perplexity.ai'  # optional, defaults to this", file=sys.stderr)
    sys.exit(1)

print("🧪 Testing Perplexity API connection...")
print(f"   Base URL: {BASE_URL}")
print(f"   API Key: {API_KEY[:10]}...{API_KEY[-4:]}")
print("")

try:
    resp = requests.post(
        f"{BASE_URL}/chat/completions",
        headers={
            "Authorization": f"Bearer {API_KEY}",
            "Content-Type": "application/json",
        },
        json={
            "model": "sonar-pro",
            "messages": [
                {
                    "role": "user",
                    "content": "Say hello from Perplexity integrated into OpenClaw via Cursor."
                }
            ],
            "max_tokens": 128,
            "temperature": 0.2,
        },
        timeout=60,
    )

    resp.raise_for_status()
    data = resp.json()
    
    # Extract assistant message
    assistant_content = data.get("choices", [{}])[0].get("message", {}).get("content", "")
    
    if assistant_content:
        print("✅ Success! Perplexity API is working.")
        print("")
        print("Response:")
        print("-" * 60)
        print(assistant_content)
        print("-" * 60)
        print("")
        print("✅ Perplexity tool is ready to use in OpenClaw!")
    else:
        print("⚠️  API responded but no content in response")
        print(f"   Full response: {data}")
        sys.exit(1)

except requests.exceptions.RequestException as e:
    print(f"❌ Error connecting to Perplexity API: {e}", file=sys.stderr)
    if hasattr(e, 'response') and e.response is not None:
        print(f"   Status: {e.response.status_code}", file=sys.stderr)
        print(f"   Response: {e.response.text}", file=sys.stderr)
    sys.exit(1)
except KeyError as e:
    print(f"❌ Unexpected response format: {e}", file=sys.stderr)
    print(f"   Response data: {data}", file=sys.stderr)
    sys.exit(1)
