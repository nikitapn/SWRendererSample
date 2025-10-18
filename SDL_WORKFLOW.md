# Quick Reference Guide for SDL Development

## Daily Workflow

### 1. Start Working on SDL
```bash
cd external/SDL
git checkout main  # or your working branch
git pull origin main
```

### 2. Make Changes to SDL
Edit SDL source files as needed, then:

```bash
cd external/SDL
git add <files>
git commit -m "Description of your changes"
git push origin main  # or your branch name
```

### 3. Update Parent Project
After committing SDL changes:

```bash
cd ../..  # Back to project root
git add external/SDL
git commit -m "Update SDL submodule to include [your changes]"
```

## Common Operations

### Create Experimental Branch in SDL
```bash
cd external/SDL
git checkout -b experiment/my-feature
# Make changes...
git push -u origin experiment/my-feature
```

### Switch Between SDL Branches
```bash
cd external/SDL
git checkout <branch-name>
cd ../..
git add external/SDL
git commit -m "Switch SDL to branch <branch-name>"
```

### View SDL Commit History
```bash
cd external/SDL
git log --oneline -10
```

### Sync with Upstream SDL (if you want to merge from original SDL)
```bash
cd external/SDL
git remote add upstream https://github.com/libsdl-org/SDL
git fetch upstream
git merge upstream/main
git push origin main
```

## Troubleshooting

### Submodule Out of Sync
```bash
git submodule update --init --recursive
```

### Detached HEAD in Submodule
```bash
cd external/SDL
git checkout main
```

### Discard Local SDL Changes
```bash
cd external/SDL
git reset --hard origin/main
```

## Build Commands

### Clean Build
```bash
./gradlew clean
./gradlew assembleDebug
```

### Install on Device
```bash
./gradlew installDebug
```
