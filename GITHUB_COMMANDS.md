# GitHub Commands Guide

## PUSHING YOUR CODE TO GITHUB

### If your project is NOT a Git repository yet:

```bash
# Navigate to your project folder
cd "D:\Ai Projects\your-project-name"

# Initialize Git repository
git init

# Add all files
git add .

# Make your first commit
git commit -m "Initial commit"

# Add your GitHub repository as remote (replace with your repo URL)
git remote add origin https://github.com/amrobillions/your-repo-name.git

# Push to GitHub
git branch -M main
git push -u origin main
```

### If your project IS already a Git repository:

```bash
# Navigate to your project folder
cd "D:\Ai Projects\your-project-name"

# Check status
git status

# Add your changes
git add .

# Commit your changes
git commit -m "Description of your changes"

# Push to GitHub
git push
```

---

## PULLING A PROJECT FROM GITHUB

### Option 1: Using GitHub Desktop
1. Open GitHub Desktop
2. Click **File → Clone Repository**
3. Select the repository from your GitHub account
4. Choose where to save it locally
5. Click **Clone**

### Option 2: Using Command Line

```bash
# Navigate to where you want the project
cd "D:\Ai Projects"

# Clone the repository
git clone https://github.com/amrobillions/repo-name.git

# This will create a folder with the repo name
```

### To pull latest changes from an existing cloned repository:

```bash
# Navigate to the project folder
cd "D:\Ai Projects\repo-name"

# Pull latest changes
git pull
```

---

## Quick Reference

- `git status` - See what files have changed
- `git add .` - Stage all changes
- `git commit -m "message"` - Save changes with a message
- `git push` - Upload to GitHub
- `git pull` - Download latest from GitHub
- `git clone <url>` - Download a repository

