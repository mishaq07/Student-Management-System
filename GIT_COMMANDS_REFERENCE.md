# Quick Git Commands Reference

## ?? QUICK START (Copy & Paste These Commands)

### Step 1: Clean Project
```cmd
cd C:\path\to\WebApplication2
rmdir bin /s /q
rmdir obj /s /q
```

### Step 2: Update Connection Strings
Edit these files and replace credentials with placeholders:
- StudentDashboard.aspx.cs
- Admission.aspx.cs
- Payment.aspx.cs
- FollowUp.aspx.cs
- Home.aspx.cs
- login.aspx.cs

### Step 3: Initialize Git
```bash
git init
git add .
git commit -m "Initial commit: Student Management System"
```

### Step 4: Connect to GitHub
```bash
git remote add origin https://github.com/yourusername/Student-Management-System.git
git branch -M main
git push -u origin main
```

---

## ?? Complete Git Commands List

### Configuration
```bash
# Set username
git config --global user.name "Your Name"

# Set email
git config --global user.email "your@email.com"

# View configuration
git config --list
```

### Repository Setup
```bash
# Initialize new repository
git init

# Clone existing repository
git clone https://github.com/username/repository.git

# Add remote repository
git remote add origin https://github.com/username/repository.git

# View remotes
git remote -v

# Change remote URL
git remote set-url origin https://github.com/username/new-repository.git
```

### Staging & Committing
```bash
# Add specific file
git add filename.txt

# Add all files
git add .

# Add all changes but not new files
git add -u

# Interactive staging
git add -p

# Commit changes
git commit -m "Description of changes"

# Commit with detailed message
git commit -m "Title" -m "Description body"

# Amend last commit
git commit --amend -m "New message"

# Skip staging area
git commit -a -m "Message"

# View staged changes
git diff --staged
```

### Branches
```bash
# List local branches
git branch

# List remote branches
git branch -r

# List all branches
git branch -a

# Create new branch
git branch feature-name

# Create and switch to new branch
git checkout -b feature-name

# Switch branch
git checkout branch-name

# Delete branch
git branch -d branch-name

# Force delete branch
git branch -D branch-name

# Rename branch
git branch -m old-name new-name

# Rename current branch
git branch -m new-name

# Push branch to remote
git push origin branch-name

# Set upstream branch
git push -u origin branch-name
```

### Pulling & Pushing
```bash
# Fetch updates from remote (no merge)
git fetch origin

# Pull updates from remote (fetch + merge)
git pull origin main

# Push to remote
git push origin main

# Push all branches
git push --all

# Push with tags
git push origin --tags

# Force push (use carefully!)
git push origin --force

# Delete remote branch
git push origin --delete branch-name
```

### Status & History
```bash
# Check status
git status

# View short status
git status -s

# View commit history
git log

# View last 5 commits
git log -5

# View with graph
git log --graph --oneline --all

# View specific file history
git log -- filename.txt

# View changes in commits
git log -p

# View author statistics
git log --shortstat

# Search commits by message
git log --grep="search term"

# View diff
git diff

# View staged diff
git diff --staged

# View diff between branches
git diff branch1 branch2

# View specific file diff
git diff filename.txt
```

### Undoing Changes
```bash
# Discard changes in working directory
git checkout -- filename.txt

# Unstage file
git reset HEAD filename.txt

# Undo last commit (keep changes)
git reset --soft HEAD~1

# Undo last commit (discard changes)
git reset --hard HEAD~1

# Revert commit (creates new commit)
git revert commit-hash

# Stash changes temporarily
git stash

# View stashed changes
git stash list

# Apply stashed changes
git stash apply

# Apply and delete stashed changes
git stash pop

# Delete stash
git stash drop
```

### Tagging
```bash
# Create lightweight tag
git tag v1.0.0

# Create annotated tag
git tag -a v1.0.0 -m "Version 1.0.0"

# List tags
git tag

# Push tag
git push origin v1.0.0

# Push all tags
git push origin --tags

# Delete local tag
git tag -d v1.0.0

# Delete remote tag
git push origin --delete v1.0.0
```

### Merging
```bash
# Merge branch into current branch
git merge branch-name

# Merge with commit message
git merge branch-name -m "Merge message"

# Abort merge
git merge --abort

# Merge specific commit
git merge commit-hash
```

### Rebasing
```bash
# Rebase current branch on another
git rebase main

# Interactive rebase last 3 commits
git rebase -i HEAD~3

# Continue rebase after conflict
git rebase --continue

# Abort rebase
git rebase --abort
```

### Checking & Cleaning
```bash
# Check if file is ignored
git check-ignore -v filename.txt

# Remove untracked files (dry run)
git clean -n

# Remove untracked files
git clean -f

# Remove untracked directories
git clean -fd

# View ignored files
git ls-files --others -i --exclude-standard
```

### Remotes & Collaboration
```bash
# View remote details
git remote show origin

# Fetch from specific remote
git fetch remote-name

# Pull from specific remote
git pull remote-name branch-name

# Push to specific remote
git push remote-name branch-name

# Create pull request (GitHub CLI)
gh pr create --title "Title" --body "Description"

# List pull requests
gh pr list

# Checkout pull request
gh pr checkout PR_NUMBER
```

---

## ?? Common Workflows

### Feature Development Workflow
```bash
# 1. Create feature branch
git checkout -b feature/new-feature

# 2. Make changes
# ... edit files ...

# 3. Stage and commit
git add .
git commit -m "Add new feature"

# 4. Push to remote
git push -u origin feature/new-feature

# 5. Create pull request on GitHub

# 6. After merge, cleanup
git checkout main
git pull origin main
git branch -d feature/new-feature
```

### Bug Fix Workflow
```bash
# 1. Create bug fix branch
git checkout -b bugfix/issue-123

# 2. Fix the bug
# ... edit files ...

# 3. Commit fix
git add .
git commit -m "Fix: Issue 123 - Bug description"

# 4. Push and create PR
git push -u origin bugfix/issue-123

# 5. After merge, cleanup
git checkout main
git pull origin main
git branch -d bugfix/issue-123
```

### Release Workflow
```bash
# 1. Create release branch
git checkout -b release/v1.0.0

# 2. Update version numbers and docs
# ... edit files ...

# 3. Commit version bump
git add .
git commit -m "Bump version to 1.0.0"

# 4. Tag release
git tag -a v1.0.0 -m "Release version 1.0.0"

# 5. Push and merge to main
git push origin release/v1.0.0
git push origin v1.0.0

# 6. Merge back to develop
git checkout develop
git merge release/v1.0.0

# 7. Cleanup
git branch -d release/v1.0.0
```

### Sync Fork Workflow
```bash
# 1. Add upstream remote
git remote add upstream https://github.com/original-owner/repository.git

# 2. Fetch upstream changes
git fetch upstream

# 3. Rebase on upstream
git rebase upstream/main

# 4. Push to fork
git push origin main
```

---

## ?? Troubleshooting Commands

### Conflicts
```bash
# During merge, view conflicted files
git status

# View conflict markers
git diff

# Resolve conflicts, then
git add .
git commit -m "Resolve merge conflicts"
```

### Undo Recent Actions
```bash
# Undo last push (local repo)
git reset --soft HEAD~1

# Undo last push (to remote - use revert instead)
git revert HEAD

# Find lost commits
git reflog

# Restore to specific commit
git reset --hard commit-hash
```

### Large Files/Slow Operations
```bash
# Check repository size
git rev-list --all --objects | sed -n $(git rev-list --objects --all | cut -f1 -d' ' | git cat-file --batch-check | grep blob | sort -k3 -n | tail -10 | while read hash type size; do echo -n "-e $hash/p ";done) | sort -k3 -n | tail -10

# Remove large file from history
git filter-branch --tree-filter 'rm -f large-file.zip' HEAD

# Garbage collection
git gc --aggressive
```

### Authentication Issues
```bash
# Update stored credentials
git config --global credential.helper cache

# Test SSH connection
ssh -T git@github.com

# Update SSH key
ssh-keygen -t ed25519 -C "your@email.com"
```

---

## ?? Git Aliases (Time Savers)

```bash
# Add these to ~/.gitconfig or use:
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.ci commit
git config --global alias.st status
git config --global alias.log1 "log --oneline --graph --all"
git config --global alias.amend "commit --amend --no-edit"
git config --global alias.unstage "reset HEAD"
git config --global alias.last "log -1 HEAD"
git config --global alias.visual "log --graph --oneline --all"

# Usage:
git co main
git br -a
git ci -m "message"
git st
```

---

## ? Pre-Push Checklist

Before pushing to GitHub:

```bash
# View what will be pushed
git log origin/main..main

# Check for large files
git ls-files -l | sort -k4 -n | tail -10

# Verify all changes staged
git status

# Check commit message quality
git log --oneline -5

# Dry run push
git push --dry-run origin main
```

---

## ?? Git Best Practices

### Commit Messages
```
? Good:
git commit -m "Add payment calculation feature

- Implement recurring payment logic
- Add validation for payment amounts
- Update database schema"

? Bad:
git commit -m "fix"
git commit -m "asdf"
git commit -m "updates"
```

### Branch Naming
```
? Good:
feature/user-authentication
bugfix/payment-validation
release/v1.0.0
hotfix/security-patch

? Bad:
feature1
fix-stuff
update
random-branch
```

### Workflow Guidelines
1. Create descriptive commit messages
2. Commit frequently (logical units)
3. Push daily to backup on remote
4. Never force push to shared branches
5. Review changes before committing
6. Use branches for features
7. Keep main/master deployable

---

## ?? Quick Command Cheatsheet

| Action | Command |
|--------|---------|
| View status | `git status` |
| Add all | `git add .` |
| Commit | `git commit -m "msg"` |
| Push | `git push origin main` |
| Pull | `git pull origin main` |
| Create branch | `git checkout -b feature` |
| Switch branch | `git checkout main` |
| Delete branch | `git branch -d feature` |
| View history | `git log --oneline` |
| Undo changes | `git reset --hard HEAD` |
| Tag release | `git tag v1.0.0` |
| Merge branch | `git merge feature` |

---

**Version**: 1.0
**Last Updated**: 2024
