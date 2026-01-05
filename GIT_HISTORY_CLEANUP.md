# Git History Cleanup - Remove Secrets from Commits

## Problem

GitHub push protection is blocking your push because Stripe API keys exist in **previous commits** in your Git history, even though they've been removed from current files.

---

## Solution Options

### Option 1: Rewrite Git History (Recommended for Security)

This removes the secrets from all commit history:

#### Using git filter-branch:

```bash
# Navigate to your repository
cd ~/Desktop/E-commerce/mern-ecommerce

# Create a backup branch first
git branch backup-before-cleanup

# Remove the secret key from all commits
git filter-branch --force --index-filter \
  "git rm --cached --ignore-unmatch STRIPE_INTEGRATION.md STRIPE_KEY_SETUP.md SECRETS_REMOVED.md || true" \
  --prune-empty --tag-name-filter cat -- --all

# Force push (this rewrites history)
git push origin --force --all
```

#### Using BFG Repo-Cleaner (Easier):

1. Download BFG: https://rtyley.github.io/bfg-repo-cleaner/
2. Create a file with the secret key to remove:
   ```bash
   echo 'sk_test_YOUR_SECRET_KEY_HERE' > secrets.txt
   ```
3. Run BFG:
   ```bash
   java -jar bfg.jar --replace-text secrets.txt
   git reflog expire --expire=now --all
   git gc --prune=now --aggressive
   ```
4. Force push:
   ```bash
   git push origin --force --all
   ```

---

### Option 2: Use GitHub's Allow Feature (Not Recommended)

⚠️ **Warning**: This bypasses security protection. Only use if you've already rotated the keys.

1. Visit the URL provided in the error:
   ```
   https://github.com/masrialx/mern-ecommerce/security/secret-scanning/unblock-secret/37piIylJkrC0KcCQUvTCHisTVEc
   ```
2. Click "Allow secret" (only if you've rotated the keys)

---

### Option 3: Start Fresh (Easiest but loses history)

If the repository is new and you don't mind losing commit history:

```bash
# Remove .git directory
rm -rf .git

# Initialize new repository
git init
git add .
git commit -m "Initial commit - secrets removed"
git branch -M main
git remote add origin https://github.com/masrialx/mern-ecommerce.git
git push -u origin main --force
```

---

## Recommended Approach

### Step 1: Rotate Your Stripe Keys First

**IMPORTANT**: Do this before anything else!

1. Go to [Stripe Dashboard](https://dashboard.stripe.com/test/apikeys)
2. Click "Reveal test key token" next to your secret key
3. Click "Roll key" to regenerate
4. Copy the new keys
5. Update your `.env` files with the new keys

### Step 2: Clean Current Files (Already Done ✅)

All current files are clean - no secrets remain.

### Step 3: Clean Git History

Use Option 1 (git filter-branch) or Option 3 (fresh start) depending on your needs.

---

## Verification

After cleaning history, verify:

```bash
# Check that secrets are gone from history
git log --all --full-history --source -- STRIPE_INTEGRATION.md | grep -i "sk_test"
# Should return no results

# Check current files
grep -r "51SlDjs" . --exclude-dir=node_modules
# Should return no results
```

---

## After Cleanup

1. ✅ Update your `.env` files with new rotated keys
2. ✅ Verify the application works with new keys
3. ✅ Monitor Stripe dashboard for any unauthorized usage
4. ✅ Never commit actual keys again

---

## Prevention

To prevent this in the future:

1. ✅ Use `.gitignore` (already done)
2. ✅ Use environment variables (already done)
3. ✅ Use placeholder values in documentation
4. ✅ Use pre-commit hooks to scan for secrets:
   ```bash
   npm install --save-dev git-secrets
   git secrets --install
   git secrets --register-aws
   ```

---

*Choose the option that best fits your situation. Option 1 is recommended for maintaining history while removing secrets.*

