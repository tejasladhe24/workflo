#!/usr/bin/env bash
set -euo pipefail

REPO="${1:-tejasladhe24/durableflow}"

echo "1. Creating GitHub repository ${REPO}..."
gh repo create "${REPO}" --public --source=. --remote=origin --description "Multi-tenant durable AI agent & workflow execution platform (Turborepo microservices + Vite microfrontends)"

echo "2. Pushing dev and main branches..."
git push -u origin dev
git push -u origin main

echo "3. Setting dev as default branch and enabling auto-delete head branch on merge..."
gh api -X PATCH "repos/${REPO}" \
  -f default_branch=dev \
  -F delete_branch_on_merge=true

echo "4. Creating branch ruleset for dev and main (PR-only, no direct pushes)..."
for BRANCH in dev main; do
  gh api -X POST "repos/${REPO}/rulesets" --input - <<EOF
{
  "name": "protect-${BRANCH}-pr-only",
  "target": "branch",
  "enforcement": "active",
  "conditions": {
    "ref_name": {
      "include": ["refs/heads/${BRANCH}"],
      "exclude": []
    }
  },
  "rules": [
    { "type": "pull_request", "parameters": { "required_approving_review_count": 0, "dismiss_stale_reviews_on_push": true, "require_code_owner_review": false, "require_last_push_approval": false, "required_review_thread_resolution": false } },
    { "type": "non_fast_forward" },
    { "type": "deletion" }
  ]
}
EOF
done

echo "Done! ${REPO} is configured with dev (default), main (production), auto-delete on merge, and PR-only rulesets."
