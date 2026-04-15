# **Git Cheat Sheet**

A quick reference guide for everyday Git operations used in this project.

## **1. Branch Basics**

### Create a new branch from `develop`

```bash
git checkout develop
git pull
git checkout -b feature/my-feature
```

### Switch branches

```bash
git checkout develop
git checkout feature/my-feature
```

### List branches

```bash
git branch
git branch -a
```

```bash
git branch
git branch -a
```

---

## **2. Committing Changes**

### Check what changed

```bash
git status
git diff
```

### Stage changes

```bash
git add .
```

```bash
git add .
git add file.py
git add -p
```

### Commit

```bash
git commit -m "Describe your change"
```

### Amend last commit (without changing message)

```bash
git commit --amend --no-edit
```

---

## **3. Syncing With Remote**

### Pull latest changes

```bash
git pull
```

### Push your branch

```bash
git push -u origin feature/my-feature
```

```bash
git push -u origin feature/my-feature
```

### Push updates

```bash
git push
```

```bash
git push
```

---

## **4. Merging**

### Merge a feature branch into develop

```bash
git checkout develop
git pull
git merge feature/my-feature
git push
```

### Merge develop into your feature branch (to stay up to date)

```bash
git checkout develop
git pull
git checkout feature/my-feature
git merge develop
```

### Resolve merge conflicts

1. Edit conflicting files  
2. Mark them resolved:

   ```bash
   git add .
   ```

3. Complete the merge:

   ```bash
   git commit
   ```

---

## **5. Deleting Branches**

### Delete a local branch

```bash
git branch -d feature/my-feature
```

### Delete a remote branch

```bash
git push origin --delete feature/my-feature
```
```bash
git push origin --delete feature/my-feature
```

---

## **6. Stashing**

### Temporarily save uncommitted work

```bash
git stash
```

### Restore stashed work

```bash
git stash pop
```

### List stashes

```bash
git stash list
```

```bash
git stash list
```

---

## **7. Viewing History**

### Show commit history

```bash
git log
```

### One‑line history

```bash
git log --oneline
```

### Show changes in a commit

```bash
git show <commit>
```

---

## **8. Undoing Things**

### Unstage a file

```bash
git restore --staged file.py
```

### Discard local changes

```bash
git restore file.py
```

```bash
git restore file.py
```

### Reset to previous commit (soft)

```bash
git reset --soft HEAD~1
```

### Reset to previous commit (hard — destructive)

```bash
git reset --hard HEAD~1
```

---

## **9. Tags (Releases)**

### Create a tag

```bash
git tag -a v1.0.0 -m "Release 1.0.0"
```

### Push tags

```bash
git push --tags
```

```bash
git push --tags
```

---

## **10. Useful Shortcuts**

### Show which branch you’re on

```bash
git branch --show-current
```

### Show remote URLs

```bash
git remote -v
```bash
git remote -v
```

### Clean untracked files

```bash
git clean -fd

```bash
git clean -fd
```

```bash
git clean -fd
```

---

## **Recommended Branch Naming**

| Type | Pattern | Example |
|------|---------|---------|
| Feature | `feature/<name>` | `feature/auth-api` |
| Hotfix | `hotfix/<issue>` | `hotfix/login-crash` |
| Release | `release/<version>` | `release/1.2.0` |

---

If you want, I can also generate:

- a **Git Flow diagram**  
- a **commit message convention guide (Conventional Commits)**  
- a **PR template**  
- a **GitHub Actions CI workflow**  

Just tell me what you want next.
