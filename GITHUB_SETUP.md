# GitHub Repository Setup Guide

This guide walks you through creating a GitHub repository and pushing your IS218 assignment code.

## 📋 Prerequisites

- [ ] Git installed on your system
- [ ] GitHub account created
- [ ] All assignment files completed

### Check if Git is Installed

```bash
git --version
```

If not installed, download from: https://git-scm.com/downloads

## 🚀 Step-by-Step Instructions

### Step 1: Configure Git (First Time Only)

If you haven't used Git before on this computer, configure your identity:

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Step 2: Create GitHub Repository

1. **Go to GitHub**: https://github.com/new

2. **Repository Settings**:
   - **Repository name**: `is218-fastapi-postgresql` (or your choice)
   - **Description**: "IS218 Assignment: FastAPI with PostgreSQL and pgAdmin using Docker Compose"
   - **Visibility**: Choose **Public** (or Private if sharing with instructor)
   - **DO NOT** check these options:
     - ❌ Add a README file (we already have one)
     - ❌ Add .gitignore (we already have one)
     - ❌ Choose a license

3. **Click**: "Create repository"

4. **Copy the repository URL**: You'll see something like:
   ```
   https://github.com/YOUR_USERNAME/is218-fastapi-postgresql.git
   ```

### Step 3: Initialize Local Git Repository

Open terminal and navigate to your project:

```bash
cd /Users/liam/Documents/IS218
```

Initialize Git repository:

```bash
git init
```

### Step 4: Add All Files

Add all project files to staging:

```bash
git add .
```

Check what will be committed:

```bash
git status
```

You should see all your files listed in green.

### Step 5: Create First Commit

```bash
git commit -m "Initial commit: FastAPI with PostgreSQL assignment

- Docker Compose setup with FastAPI, PostgreSQL, and pgAdmin
- Complete SQL scripts for CRUD operations
- FastAPI application with RESTful endpoints
- Comprehensive documentation and guides
- Assignment reflection template"
```

### Step 6: Connect to GitHub

Replace `YOUR_USERNAME` and `YOUR_REPO` with your actual GitHub username and repository name:

```bash
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
```

### Step 7: Push to GitHub

```bash
git push -u origin main
```

You may be prompted for your GitHub credentials:
- **Username**: Your GitHub username
- **Password**: Your Personal Access Token (not your password!)

> **Note**: GitHub requires Personal Access Tokens instead of passwords.
> See "GitHub Authentication" section below if you don't have one.

### Step 8: Verify on GitHub

1. Open your repository URL in a browser
2. You should see all your files
3. Verify README.md displays correctly

**📸 SCREENSHOT**: Capture your GitHub repository page showing all files

## 🔐 GitHub Authentication

### Option 1: Personal Access Token (Recommended)

1. Go to: https://github.com/settings/tokens
2. Click "Generate new token" → "Generate new token (classic)"
3. Give it a name: "IS218 Assignment"
4. Select scopes:
   - ✅ `repo` (full control of private repositories)
5. Click "Generate token"
6. **COPY THE TOKEN IMMEDIATELY** (you won't see it again!)
7. Use this token as your password when pushing

### Option 2: GitHub Desktop (Easiest)

1. Download: https://desktop.github.com/
2. Install and sign in to GitHub
3. File → Add Local Repository
4. Select `/Users/liam/Documents/IS218`
5. Publish repository

### Option 3: SSH Keys (Advanced)

If you prefer SSH:

```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your.email@example.com"

# Copy public key
cat ~/.ssh/id_ed25519.pub

# Add to GitHub: Settings → SSH and GPG keys → New SSH key
```

Then use SSH URL:
```bash
git remote set-url origin git@github.com:YOUR_USERNAME/YOUR_REPO.git
```

## 📝 Making Additional Changes

After the initial push, if you need to update files:

```bash
# Make your changes to files

# Stage changes
git add .

# Commit with descriptive message
git commit -m "Description of changes"

# Push to GitHub
git push
```

## 🌿 Git Best Practices

### Commit Messages

Good commit messages:
- ✅ "Add CASCADE delete demonstration"
- ✅ "Fix: Update PostgreSQL connection string"
- ✅ "Docs: Add troubleshooting section to README"

Poor commit messages:
- ❌ "Update"
- ❌ "Fix stuff"
- ❌ "asdf"

### What to Commit

**DO commit**:
- Source code (.py files)
- Configuration files (docker-compose.yml, Dockerfile)
- SQL scripts
- Documentation (.md files)
- Requirements files

**DON'T commit**:
- Virtual environments
- `__pycache__/` directories
- `.pyc` files
- Database data files
- Sensitive information (passwords, API keys)
- OS-specific files (.DS_Store)

> **Note**: The `.gitignore` file already excludes these!

## 🔍 Verify Your Repository

Check that these files are visible on GitHub:

**Root Directory**:
- [ ] README.md
- [ ] docker-compose.yml
- [ ] Dockerfile
- [ ] requirements.txt
- [ ] .gitignore
- [ ] .env
- [ ] QUICK_START.md
- [ ] DOCKER_SETUP.md
- [ ] SCREENSHOT_GUIDE.md
- [ ] REFLECTION_TEMPLATE.md
- [ ] PROJECT_SUMMARY.md
- [ ] check_environment.sh

**app/ Directory**:
- [ ] __init__.py
- [ ] main.py
- [ ] database.py
- [ ] models.py
- [ ] schemas.py

**sql_scripts/ Directory**:
- [ ] 01_create_tables.sql
- [ ] 02_insert_records.sql
- [ ] 03_query_data.sql
- [ ] 04_update_record.sql
- [ ] 05_delete_record.sql

## 🎯 Repository Checklist for Grading

Make sure your repository:

- [ ] Is accessible (public or shared with instructor)
- [ ] Has a descriptive name
- [ ] Contains all required files
- [ ] README.md displays properly
- [ ] Has at least one meaningful commit
- [ ] Shows your username as the author
- [ ] No unnecessary files committed (no __pycache__, etc.)

## 📤 Submission

Once your repository is ready:

1. **Copy the repository URL**:
   ```
   https://github.com/YOUR_USERNAME/YOUR_REPO
   ```

2. **Submit to your Learning Management System**:
   - Paste the GitHub repository URL
   - Upload your screenshots document
   - Upload your reflection document

3. **Double-check**:
   - Try accessing the URL in an incognito window
   - Verify all files are visible
   - Confirm README renders correctly

## 🐛 Troubleshooting

### "repository not found" error
**Solution**: Check the URL is correct and repository exists

### "Permission denied" error
**Solution**: 
- Check your Personal Access Token is correct
- Ensure token has `repo` scope
- Try re-generating a new token

### "Updates were rejected" error
**Solution**: 
```bash
git pull origin main --rebase
git push
```

### Files not showing up on GitHub
**Solution**:
```bash
# Check git status
git status

# If files are untracked, add them
git add .
git commit -m "Add missing files"
git push
```

### Want to remove sensitive data
**Solution**:
```bash
# Remove from Git but keep locally
git rm --cached filename

# Add to .gitignore
echo "filename" >> .gitignore

# Commit and push
git commit -m "Remove sensitive file"
git push
```

## 📚 Git Resources

- **Git Basics**: https://git-scm.com/book/en/v2/Getting-Started-About-Version-Control
- **GitHub Guides**: https://guides.github.com/
- **Git Cheat Sheet**: https://education.github.com/git-cheat-sheet-education.pdf
- **GitHub Desktop**: https://desktop.github.com/

## ✅ Quick Reference

### Essential Commands

```bash
# Initial setup
git init
git add .
git commit -m "message"
git branch -M main
git remote add origin URL
git push -u origin main

# Making updates
git add .
git commit -m "message"
git push

# Check status
git status
git log

# View changes
git diff

# Undo changes (before commit)
git restore filename
```

## 🎓 Understanding Git Terms

- **Repository (Repo)**: Project folder tracked by Git
- **Commit**: Snapshot of your files at a point in time
- **Branch**: Parallel version of code (main is default)
- **Remote**: GitHub copy of your repository
- **Push**: Upload commits to GitHub
- **Pull**: Download commits from GitHub
- **Clone**: Download entire repository

## 💡 Pro Tips

1. **Commit Often**: Make small, logical commits
2. **Write Clear Messages**: Future you will thank you
3. **Check Before Push**: Review with `git status` and `git diff`
4. **Don't Commit Secrets**: Never commit passwords or API keys
5. **Keep README Updated**: First thing people see

---

**You're ready to submit your project! 🚀**

---

## 📧 Need Help?

If you encounter issues:
1. Check the troubleshooting section above
2. Search Google for the error message
3. Ask on course forum/Discord
4. Email instructor with:
   - The command you ran
   - The error message
   - What you've already tried

Good luck! 🎉
