#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# Lab3 – Student Version (Guided)
# Gitflows: GitHub, GitLab
# ------------------------------------------------------------
# This script prepares the minimal structure needed for TP3.
# Students must complete the TODO sections themselves.
#
# Instructions:
#   1. Read each step carefully.
#   2. Replace TODO items with your own commands.
#   3. Run the script step by step (not all at once).
# ============================================================

REPO_NAME="UCC-WeatherApp-TP3"
MAIN_BRANCH="main"

echo "==> STEP 1 — Create your project directory"
echo "TODO: Create the directory and move into it."
echo "Example:"
echo "  mkdir ${REPO_NAME}"
echo "  cd ${REPO_NAME}"
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# STEP 2 — Initialize Git
# ------------------------------------------------------------
echo "==> STEP 2 — Initialize a Git repository"
echo "TODO: Initialize Git with the main branch."
echo "Hint: git init -b main"
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# STEP 3 — Create base project files
# ------------------------------------------------------------
echo "==> STEP 3 — Create README.md and .gitignore"
echo "TODO: Create both files and add basic content."
echo "Example:"
echo "  echo '# UCC WeatherApp' > README.md"
echo "  echo 'node_modules/' > .gitignore"
echo
read -p "Press ENTER when done..."

echo "TODO: Stage and commit these files."
echo "Hint: git add . && git commit -m \"Initial commit\""
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# STEP 4 — Create the feature branch
# ------------------------------------------------------------
echo "==> STEP 4 — Create feature/wind-module branch"
echo "TODO: Create and switch to the branch."
echo "Hint: git switch -c feature/wind-module"
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# STEP 5 — Add wind.js
# ------------------------------------------------------------
echo "==> STEP 5 — Add wind.js"
echo "TODO: Create the file src/wind.js with the following content:"
cat << 'EOF'
export function getWindSpeed() {
  return 42; // TODO: Replace with real logic later
}
EOF
echo
echo "Hint: mkdir -p src && nano src/wind.js"
echo
read -p "Press ENTER when done..."

echo "TODO: Stage and commit wind.js"
echo "Hint: git add src/wind.js && git commit -m \"Add wind module\""
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# STEP 6 — Push the branch
# ------------------------------------------------------------
echo "==> STEP 6 — Push your branch to GitHub or GitLab"
echo "TODO: Add your remote and push the branch."
echo "Example:"
echo "  git remote add origin <YOUR_REMOTE_URL>"
echo "  git push -u origin feature/wind-module"
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# STEP 7 — Create PR/MR (manual step)
# ------------------------------------------------------------
echo "==> STEP 7 — Create a PR/MR on GitHub or GitLab"
echo "TODO: Open a Pull Request (GitHub) or Merge Request (GitLab)."
echo "Include:"
echo "  - Context"
echo "  - Description"
echo "  - Technical justification"
echo "  - Checklist"
echo "  - Tests"
echo "  - Impacts"
echo "  - Screenshots (optional)"
echo
echo "Deliverables:"
echo "  - Link to your PR/MR"
echo "  - Screenshot of the description"
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# STEP 8 — Code Review (manual step)
# ------------------------------------------------------------
echo "==> STEP 8 — Perform a professional code review"
echo "TODO: On a colleague's PR/MR:"
echo "  - Add 3 constructive comments"
echo "  - Suggest 1 code improvement"
echo "  - Resolve a conversation"
echo "  - Approve the PR/MR"
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# STEP 9 — CI/CD (student must create files)
# ------------------------------------------------------------
echo "==> STEP 9 — Add CI/CD configuration"
echo "TODO: Create the GitHub Actions workflow:"
echo ".github/workflows/tests.yml"
cat << 'EOF'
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
echo
echo "TODO: Commit and push the workflow."
echo
read -p "Press ENTER when done..."

echo "TODO: Create the GitLab CI file (.gitlab-ci.yml):"
cat << 'EOF'
stages:
  - test

test_job:
  stage: test
  script:
    - echo "Tests OK"
EOF
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# STEP 10 — Configure branch protection rules (manual step)
# ------------------------------------------------------------
echo "==> STEP 10 — Configure branch protection rules"

echo "TODO: On GitHub, configure the following on the main branch:"
echo "  - Require Pull Request"
echo "  - Require at least 1 review"
echo "  - Require CI to pass"
echo "  - Block direct pushes"
echo "  - Block force pushes"
echo "  - Require branch to be up to date before merging"
echo "  - (Optional) Require signed commits"
echo
echo "You will find these settings under:"
echo "  GitHub → Settings → Branches → Branch protection rules"
echo
read -p "Press ENTER when done..."

echo "TODO: On GitLab, configure the following on the main branch:"
echo "  - Protect the branch"
echo "  - Require Merge Requests"
echo "  - Require approvals (minimum 1)"
echo "  - Require pipeline to succeed"
echo "  - Block force pushes"
echo
echo "You will find these settings under:"
echo "  GitLab → Settings → Repository → Protected branches"
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# STEP 11 — Validate CI/CD on PR/MR (manual step)
# ------------------------------------------------------------
echo "==> STEP 11 — Validate CI/CD integration"

echo "TODO: Open your PR/MR and check:"
echo "  - GitHub: 'All checks passed'"
echo "  - GitLab: 'Pipeline succeeded'"
echo
echo "Take screenshots for your deliverables."
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# STEP 12 — Anti-pattern analysis (manual step)
# ------------------------------------------------------------
echo "==> STEP 12 — Analyze PR/MR anti-patterns"

echo "TODO: Review the problematic PR described in the TP:"
echo "  - 2,500 lines changed"
echo "  - 42 files modified"
echo "  - No tests"
echo "  - Description: 'Fix stuff'"
echo "  - No checklist"
echo "  - No justification"
echo "  - No documentation"
echo "  - No reviewer"
echo
echo "Work required:"
echo "  - Identify at least 8 anti-patterns"
echo "  - Rewrite a corrected PR description"
echo "  - Explain the professional risks"
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# STEP 13 — Professional analysis (manual step)
# ------------------------------------------------------------
echo "==> STEP 13 — Write your professional analysis"

echo "TODO: Write a 10–15 line explanation covering:"
echo "  - The role of PR/MR in quality"
echo "  - Their role in security"
echo "  - Their role in traceability"
echo "  - Their role in collaboration"
echo "  - Their role in CI/CD"
echo "  - Their role in governance"
echo
echo "This is part of your deliverables."
echo
read -p "Press ENTER when done..."

# ------------------------------------------------------------
# END OF Lab 3
# ------------------------------------------------------------
echo "============================================================"
echo "🎉 Lab 3 Completed!"
echo
echo "Make sure you have prepared all deliverables:"
echo "  - PR link + screenshot"
echo "  - MR link + screenshot"
echo "  - Code review screenshots"
echo "  - Branch protection screenshots"
echo "  - CI/CD screenshots"
echo "  - Anti-pattern analysis"
echo "  - Professional written analysis"
echo
echo "You can now submit your work."
echo "============================================================"

