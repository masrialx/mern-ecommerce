#!/bin/bash
# Script to remove Stripe secrets from Git history

cd "$(dirname "$0")"

echo "🔍 Searching for secrets in Git history..."

# The secret key pattern to search for (partial match to avoid exposing full key)
SECRET_PATTERN="51SlDjs"

# Find all commits containing the secret (using pattern to avoid exposing key)
COMMITS=$(git log --all --source -S "$SECRET_PATTERN" --oneline --format="%H" 2>/dev/null || true)

if [ -z "$COMMITS" ]; then
    echo "✅ No secrets found in current local history"
    echo "⚠️  Secrets may be on remote. Proceeding with full history rewrite..."
fi

echo "🧹 Cleaning Git history..."

# Remove the files from all commits
FILTER_BRANCH_SQUELCH_WARNING=1 git filter-branch --force \
  --index-filter 'git rm --cached --ignore-unmatch STRIPE_INTEGRATION.md STRIPE_KEY_SETUP.md SECRETS_REMOVED.md 2>/dev/null || true' \
  --prune-empty \
  --tag-name-filter cat \
  -- --all

# Also use tree-filter to ensure files are removed
FILTER_BRANCH_SQUELCH_WARNING=1 git filter-branch --force \
  --tree-filter 'rm -f STRIPE_INTEGRATION.md STRIPE_KEY_SETUP.md SECRETS_REMOVED.md 2>/dev/null || true' \
  --prune-empty \
  --tag-name-filter cat \
  -- --all

# Clean up
echo "🧹 Cleaning up Git references..."
rm -rf .git/refs/original/
git reflog expire --expire=now --all
git gc --prune=now --aggressive

echo "✅ Git history cleaned!"
echo ""
echo "📋 Next steps:"
echo "1. Verify: git log --all -S '51SlDjs' (should return nothing)"
echo "2. Force push: git push origin --force --all"
echo ""
echo "⚠️  IMPORTANT: Rotate your Stripe keys before pushing!"

