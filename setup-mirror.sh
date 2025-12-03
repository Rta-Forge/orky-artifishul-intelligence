#!/bin/bash
# Setup script for mirroring orky-artifishul-intelligence to Rta-Forge

set -e

echo "🔧 Setting up mirror configuration..."

# Configure remotes
git remote set-url origin https://github.com/Rta-Forge/orky-artifishul-intelligence.git
git remote set-url --push origin https://github.com/Rta-Forge/orky-artifishul-intelligence.git

# Add upstream if it doesn't exist
if ! git remote get-url upstream &>/dev/null; then
    git remote add upstream https://github.com/guhakashyap/orky-artifishul-intelligence.git
fi

echo "✅ Remotes configured:"
git remote -v

echo ""
echo "📤 Pushing to Rta-Forge..."
git push -u origin main

echo ""
echo "✅ Mirror setup complete!"
echo ""
echo "To sync updates from upstream in the future, run:"
echo "  git fetch upstream"
echo "  git push origin main"
echo ""
echo "Or set up automatic syncing with a GitHub Action or webhook."

