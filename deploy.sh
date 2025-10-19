#!/bin/bash

# 🚀 Quick Deploy Script for Kaitlyn's Website
# This script will help you push to GitHub

echo "✨ Kaitlyn's Website Deployment ✨"
echo ""
echo "⚠️  Authentication Required!"
echo ""
echo "You're currently authenticated as 'soyRex-codes' but need to push to 'rajkk0213-dot'."
echo ""
echo "Please choose an option:"
echo ""
echo "1️⃣  Use GitHub Personal Access Token (Recommended)"
echo "   - Go to: https://github.com/settings/tokens"
echo "   - Generate new token (classic) with 'repo' scope"
echo "   - Copy the token"
echo ""
echo "2️⃣  Use GitHub CLI"
echo "   - Run: brew install gh"
echo "   - Run: gh auth login"
echo ""
echo "3️⃣  Setup SSH Key"
echo "   - Follow: https://docs.github.com/en/authentication/connecting-to-github-with-ssh"
echo ""
read -p "Which option would you like? (1/2/3): " choice

case $choice in
    1)
        echo ""
        echo "Great! Now run:"
        echo "git push -u origin main"
        echo ""
        echo "When prompted:"
        echo "Username: rajkk0213-dot"
        echo "Password: [paste your personal access token]"
        ;;
    2)
        echo ""
        echo "Installing GitHub CLI..."
        if command -v gh &> /dev/null; then
            echo "✅ GitHub CLI already installed"
        else
            brew install gh
        fi
        echo ""
        echo "Now run: gh auth login"
        echo "Then run: git push -u origin main"
        ;;
    3)
        echo ""
        echo "Changing remote to SSH..."
        git remote set-url origin git@github.com:rajkk0213-dot/kaitlyn.github.io.git
        echo "✅ Remote updated to SSH"
        echo ""
        echo "Now run: git push -u origin main"
        ;;
    *)
        echo "Invalid option. Please run the script again."
        ;;
esac

echo ""
echo "After successful push:"
echo "1. Go to: https://github.com/rajkk0213-dot/kaitlyn.github.io/settings/pages"
echo "2. Select 'main' branch under Source"
echo "3. Click Save"
echo "4. Your site will be live! 🎉"
echo ""
