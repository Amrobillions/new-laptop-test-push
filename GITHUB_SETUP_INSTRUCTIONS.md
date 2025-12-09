# GitHub Login Setup Instructions

## Step 1: Create a Personal Access Token (PAT)

1. Go to: https://github.com/settings/tokens
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. Give it a name (e.g., "Windows Git Access")
4. Set expiration (choose your preference, or "No expiration")
5. Select the following scopes:
   - ✅ **repo** (Full control of private repositories)
   - ✅ **workflow** (Update GitHub Action workflows)
6. Click **"Generate token"**
7. **IMPORTANT:** Copy the token immediately (you won't see it again!)

## Step 2: Test Your Connection

After creating your token, you can test it by:

1. Cloning a repository:
   ```
   git clone https://github.com/amrobillions/your-repo.git
   ```
   When prompted:
   - Username: `amrobillions`
   - Password: **Paste your Personal Access Token** (not your GitHub password)

2. Or push to an existing repo - Git will prompt for credentials the first time.

## Your Git Configuration:
- Username: amrobillions
- Email: amrosalahbalal@gmail.com
- Authentication: HTTPS with Personal Access Token
- Credential Manager: Windows Credential Manager (will save your token)

## Note:
Your credentials will be saved in Windows Credential Manager after the first use, so you won't need to enter them every time.

