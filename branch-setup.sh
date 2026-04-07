#!/usr/bin/env bash
# branch-setup.sh
# Run from inside the exercise-repo/ directory.
# Creates all 14 session branches for the Playwright course exercise repo.
#
# Usage:
#   cd exercise-repo
#   chmod +x branch-setup.sh
#   ./branch-setup.sh
#
# After this script completes:
#   git remote add origin https://github.com/YOUR_USERNAME/playwright-course-exercises.git
#   git push --all

set -euo pipefail

echo "==> Initialising git repository..."
git init
git branch -m master main 2>/dev/null || true   # rename default branch to main

# Commit scaffold WITHOUT login.spec.ts — main is the clean scaffold baseline.
# login.spec.ts belongs only in session-00-complete and later branches.
if [ -f tests/login.spec.ts ]; then
  mv tests/login.spec.ts /tmp/_pw_login_spec.ts.bak
fi
git add .
git commit -m "chore: initial scaffold (main branch)"
if [ -f /tmp/_pw_login_spec.ts.bak ]; then
  mv /tmp/_pw_login_spec.ts.bak tests/login.spec.ts
fi
echo "    main created"

echo "==> Creating session-00-starter..."
# Branch from main — already has no test files, nothing to remove
git checkout -b session-00-starter
git commit --allow-empty -m "chore: session-00-starter — bare scaffold, no test files"
echo "    session-00-starter created"

echo "==> Creating session-00-complete..."
# Branch from session-00-starter, then add the login test
git checkout -b session-00-complete
git add tests/login.spec.ts
git commit -m "feat(session-00): add login test against Swag Labs"
echo "    session-00-complete created"

# Sessions 01-06: starter from previous complete, complete as stub
for i in 01 02 03 04 05 06; do
  prev=$((10#$i - 1))
  prev_padded=$(printf "%02d" $prev)

  echo "==> Creating session-${i}-starter (from session-${prev_padded}-complete)..."
  git checkout "session-${prev_padded}-complete"
  git checkout -b "session-${i}-starter"
  git commit --allow-empty -m "chore: session-${i}-starter checkpoint"
  echo "    session-${i}-starter created"

  echo "==> Creating session-${i}-complete (stub — content added in Phase 3/4/5)..."
  git checkout -b "session-${i}-complete"
  git commit --allow-empty -m "chore: session-${i}-complete stub"
  echo "    session-${i}-complete created"
done

echo ""
echo "==> Branch setup complete. Branches created:"
git branch --list | sort

echo ""
echo "==> Next steps:"
echo "    1. Create a new GitHub repo: playwright-course-exercises"
echo "    2. Run: git remote add origin https://github.com/YOUR_USERNAME/playwright-course-exercises.git"
echo "    3. Run: git push --all"
echo "    4. Open the repo in GitHub Codespaces to verify the devcontainer works"
