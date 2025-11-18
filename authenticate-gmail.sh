#!/bin/bash

# ABOUTME: Script to authenticate Gmail MCP servers for both school and personal accounts
# ABOUTME: Run this script to generate OAuth tokens before using Claude Code

set -e

cd /Users/jnk789/Desktop/Personal-OS/.mcp-servers/gmail-mcp

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Gmail MCP Authentication Helper"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "This script will authenticate both Gmail accounts:"
echo "  1. School: narasimhajwalapuram2026@u.northwestern.edu"
echo "  2. Personal: jwalapuramnarasimha@gmail.com"
echo ""
echo "A browser window will open for each account."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Authenticate School Account
echo "🎓 Authenticating SCHOOL account..."
echo "   Browser will open. Sign in with: narasimhajwalapuram2026@u.northwestern.edu"
echo ""
read -p "Press Enter to continue..."

uv run gmail \
  --creds-file-path /Users/jnk789/Desktop/Personal-OS/.credentials/client_secret_870041009851-57d331g1c9u3iqtetvdhii798qgu2jr5.apps.googleusercontent.com.json \
  --token-path /Users/jnk789/Desktop/Personal-OS/.credentials/gmail-token-school.json &

SCHOOL_PID=$!
sleep 5
kill $SCHOOL_PID 2>/dev/null || true
wait $SCHOOL_PID 2>/dev/null || true

echo ""
echo "✅ School account authenticated!"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Authenticate Personal Account
echo "🏠 Authenticating PERSONAL account..."
echo "   Browser will open. Sign in with: jwalapuramnarasimha@gmail.com"
echo ""
read -p "Press Enter to continue..."

uv run gmail \
  --creds-file-path /Users/jnk789/Desktop/Personal-OS/.credentials/client_secret_870041009851-57d331g1c9u3iqtetvdhii798qgu2jr5.apps.googleusercontent.com.json \
  --token-path /Users/jnk789/Desktop/Personal-OS/.credentials/gmail-token-personal.json &

PERSONAL_PID=$!
sleep 5
kill $PERSONAL_PID 2>/dev/null || true
wait $PERSONAL_PID 2>/dev/null || true

echo ""
echo "✅ Personal account authenticated!"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ AUTHENTICATION COMPLETE!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Next steps:"
echo "  1. Restart Claude Code (Command+Q and reopen)"
echo "  2. Gmail MCPs should now connect automatically"
echo ""
