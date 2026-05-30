#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fail=0

print_fail() {
  printf 'FAIL: %s\n' "$1" >&2
  fail=1
}

print_pass() {
  printf 'PASS: %s\n' "$1"
}

for dir in apps services deploy tools tmp .local .next node_modules pg redis nats; do
  if [[ -e "$repo_root/$dir" ]]; then
    print_fail "forbidden private or generated directory present: $dir"
  fi
done

while IFS= read -r file; do
  rel="${file#"$repo_root/"}"
  print_fail "forbidden sensitive filename present: $rel"
done < <(
  find "$repo_root" \
    -path "$repo_root/.git" -prune -o \
    -type f \( \
      -name '.env' -o \
      -name '.env.*' -o \
      -name '*secret*' -o \
      -name '*key*' -o \
      -name 'users.tsv' -o \
      -name '*.pem' -o \
      -name '*.p8' -o \
      -name '*.sqlite' -o \
      -name '*.db' \
    \) -print
)

while IFS= read -r file; do
  rel="${file#"$repo_root/"}"
  print_fail "application source or data file present: $rel"
done < <(
  find "$repo_root" \
    -path "$repo_root/.git" -prune -o \
    -type f \( \
      -name '*.go' -o \
      -name '*.ts' -o \
      -name '*.tsx' -o \
      -name '*.js' -o \
      -name '*.mjs' -o \
      -name '*.sql' -o \
      -name '*.yaml' -o \
      -name '*.yml' \
    \) -print
)

while IFS= read -r file; do
  rel="${file#"$repo_root/"}"
  print_fail "possible credential-like content present: $rel"
done < <(
  find "$repo_root" \
    -path "$repo_root/.git" -prune -o \
    -path "$repo_root/scripts/public-audit.sh" -prune -o \
    -type f -print0 |
    xargs -0 grep -IlE \
      'sk-[A-Za-z0-9_-]{20,}|ghp_[A-Za-z0-9_]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY-----|[A-Za-z0-9_]*(API_KEY|SECRET|TOKEN|PASSWORD|PRIVATE_KEY)[A-Za-z0-9_]*[[:space:]]*[:=][[:space:]]*["'\'']?[A-Za-z0-9_./+=-]{12,}' \
      2>/dev/null || true
)

if [[ "$fail" -ne 0 ]]; then
  printf '\nPublic audit failed. Remove the flagged files before publishing.\n' >&2
  exit 1
fi

print_pass "no forbidden source roots, sensitive filenames, or common credential patterns found"
