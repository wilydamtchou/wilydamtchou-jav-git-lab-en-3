#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# Essential TP3 Setup Script (English)
# Gitflows: PR/MR, Code Review, Branch Protection, CI/CD
# ============================================================

REPO="UCC-WeatherApp-TP3"
FEATURE_BRANCH="feature/wind-module"

# ------------------------------------------------------------
# STEP 1 — Create project directory
# ------------------------------------------------------------
mkdir -p "$REPO"
cd "$REPO"

# ------------------------------------------------------------
# STEP 2 — Initialize Git repository
# ------------------------------------------------------------
git init -b main

# ------------------------------------------------------------
# STEP 3 — Create base project files
# ------------------------------------------------------------
echo "# UCC WeatherApp - TP3" > README.md
echo "node_modules/" > .gitignore

git add .
git commit -m "Initial project setup"

# ------------------------------------------------------------
# STEP 4 — Create feature branch
# ------------------------------------------------------------
git switch -c "$FEATURE_BRANCH"

# ------------------------------------------------------------
# STEP 5 — Add wind.js module
# ------------------------------------------------------------
mkdir -p src

cat > src/wind.js << 'EOF'
export function getWindSpeed() {
  return 42;
}
EOF

git add src/wind.js
git commit -m "Add wind module"

# ------------------------------------------------------------
# STEP 6 — Add GitHub Actions CI workflow
# ------------------------------------------------------------
mkdir -p .github/workflows

cat > .github/workflows/tests.yml << 'EOF'
name: Tests
on:
  pull_request:
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - run: echo "Tests OK"
EOF

git add .github/workflows/tests.yml
git commit -m "Add GitHub Actions test workflow"

# ------------------------------------------------------------
# STEP 7 — Add GitLab CI pipeline
# ------------------------------------------------------------
cat > .gitlab-ci.yml << 'EOF'
stages:
  - test

test_job:
  stage: test
  script:
    - echo "Tests OK"
EOF

git add .gitlab-ci.yml
git commit -m "Add GitLab CI test pipeline"

# ------------------------------------------------------------
# STEP 8 — Final instructions
# ------------------------------------------------------------
echo
echo "====================================================="
echo "Essential TP3 setup completed."
echo
echo "Next manual steps:"
echo "  1. git remote add origin <URL>"
echo "  2. git push -u origin main"
echo "  3. git push -u origin $FEATURE_BRANCH"
echo "  4. Create PR/MR on GitHub or GitLab"
echo "====================================================="
