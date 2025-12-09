# GitHub Authentication Guide

## Step 1: Create Personal Access Token

1. **Open this link:** https://github.com/settings/tokens/new
   - Or go to: GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
4444444444444444
2. **Fill in the form:**
   - **Note:** Enter "Windows Git Access" or any name you like
   - **Expiration:** Choose your preference (90 days, or "No expiration")
   
3. **Select scopes (permissions):**
   - ✅ **repo** (Full control of private repositories)
     - This includes: repo:status, repo_deployment, public_repo, repo:invite, security_events
   - ✅ **workflow** (Update GitHub Action workflows) - Optional but recommended

4. **Click "Generate token"** at the bottom

5. **IMPORTANT:** Copy the token immediately! It looks like: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`
   - You won't be able to see it again!

## Step 2: Use the Token

When Git asks for credentials:
- **Username:** `Amrobillions`
- **Password:** Paste your Personal Access Token (NOT your GitHub password!)

## Step 3: Save Credentials

Windows Credential Manager will save your token automatically after the first use, so you won't need to enter it again!

