# **1. Git Workflow Guide (for your project)**

## **Overview**

Your project uses a lightweight, developer‑friendly workflow based on **Git Flow**, but simplified to avoid unnecessary ceremony.

You work with three main branch types:

- **develop** → integration branch for ongoing work  
- **feature/\*** → isolated branches for new features  
- **main** → stable, production‑ready code  

Optional branches:

- **hotfix/\*** → urgent fixes to production  
- **release/\*** → preparing a release (optional)

---

## **Daily Workflow**

### **1. Create a new feature branch**

Always branch off from `develop`:

```bash
git checkout develop
git pull
git checkout -b feature/my-new-feature
```

### **2. Work on your feature**

Make commits as usual:

```bash
git add .
git commit -m "Describe what you changed"
```

Push your branch to GitHub:

```bash
git push -u origin feature/my-new-feature
```

### **3. Keep your branch up to date**

Periodically sync with `develop`:

```bash
git checkout develop
git pull
git checkout feature/my-new-feature
git merge develop
```

Resolve conflicts if needed.

### **4. Finish your feature**

When the feature is complete:

```bash
git checkout develop
git pull
git merge feature/my-new-feature
```

If conflicts appear, resolve them, then:

```bash
git add .
git commit
```

Push the updated `develop`:

```bash
git push
```

### **5. Delete the feature branch**

Locally:

```bash
git branch -d feature/my-new-feature
```

On GitHub:

```bash
git push origin --delete feature/my-new-feature
```

---

## **Release Workflow**

When `develop` is stable and ready for release:

```bash
git checkout main
git pull
git merge develop
git push
```

Tag the release:

```bash
git tag -a v1.0.0 -m "Release 1.0.0"
git push --tags
```

---

## **Hotfix Workflow**

If production needs an urgent fix:

```bash
git checkout main
git pull
git checkout -b hotfix/critical-fix
```

Fix the issue, then:

```bash
git add .
git commit -m "Fix critical issue"
git checkout main
git merge hotfix/critical-fix
git push
```

Also merge into develop:

```bash
git checkout develop
git merge hotfix/critical-fix
git push
```

---

## **2. Branching Strategy (recommended for your project)**

Your project benefits from a **simple, predictable branching model**:

```Code
main
│
└── develop
     ├── feature/initial-setup
     ├── feature/ai-workflow
     ├── feature/frontend-pwa
     ├── feature/backend-auth
     └── feature/...
```

### **Main Branches**

### **main**

- Always stable  
- Always deployable  
- Only receives merges from `develop` or `hotfix/*`  
- Tagged with releases  

### **develop**

- Integration branch  
- All features merge here  
- Represents the next release  

---

### **Supporting Branches**

### **feature/\***

- Created from: `develop`  
- Merged back into: `develop`  
- One feature per branch  
- Short‑lived  

Examples:

```
feature/initial-setup
feature/add-login
feature/ai-bug-finder
feature/dockerize-backend
```

---

### **hotfix/\***

- Created from: `main`  
- Merged into: `main` and `develop`  
- Used only for urgent production fixes  

---

### **release/\*** (optional)

- Created from: `develop`  
- Used to prepare a release  
- Merged into: `main` and `develop`  

You can skip release branches if your project is small or fast‑moving.

---

## **Which strategy is “true”?**

✔ The **correct** structure is the one above  
✔ Your documentation should reflect this  
✔ Your scripts (like `create-task-branches.sh`) should follow it  
✔ Your workflow should always start from `develop`  

This is the cleanest, most maintainable approach for your project.

---

## If you want, I can also generate:

- A **Git cheat sheet** for your docs  
- A **branch naming convention guide**  
- A **PR template**  
- A **commit message convention** (Conventional Commits)  
- A **GitHub Actions workflow** for CI/CD  
- A **script that auto‑creates feature branches**  

Just tell me what you want next.