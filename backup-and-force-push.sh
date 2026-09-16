#!/bin/bash

# Script to backup remote main and force push local main
# Usage: ./backup-and-force-push.sh

set -e  # Exit on any error

echo "🔄 Fetching latest remote changes..."
git fetch origin

echo "💾 Creating backup branch from remote main..."
git branch backup-main origin/main

echo "🚀 Force pushing local main to remote..."
git push origin main --force

echo "✅ Done! Remote main backed up to 'backup-main' branch and local main force pushed."
echo "📝 To restore backup: git checkout backup-main && git checkout -b main && git push origin main --force"