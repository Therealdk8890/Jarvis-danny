#!/bin/bash
# Script to push jarvis-danny to GitHub

REPO_NAME="jarvis-danny"
GITHUB_USER="dk"

echo "🚀 Setting up GitHub repository for jarvis-danny"
echo ""
echo "📝 Step 1: Create the repository on GitHub"
echo "   Go to: https://github.com/new"
echo "   Repository name: $REPO_NAME"
echo "   Description: A local Jarvis-style voice assistant with RVC voice conversion"
echo "   Visibility: Choose Public or Private"
echo "   ⚠️  DO NOT initialize with README, .gitignore, or license (we already have these)"
echo ""
read -p "Press Enter after you've created the repository on GitHub..."
echo ""
echo "📤 Step 2: Adding remote and pushing..."
echo ""
read -p "Use SSH? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    REMOTE_URL="git@github.com:$GITHUB_USER/$REPO_NAME.git"
else
    REMOTE_URL="https://github.com/$GITHUB_USER/$REPO_NAME.git"
fi

git remote add origin "$REMOTE_URL" 2>/dev/null || git remote set-url origin "$REMOTE_URL"
git push -u origin main

echo ""
echo "✅ Done! Your repository is now at:"
echo "   https://github.com/$GITHUB_USER/$REPO_NAME"
