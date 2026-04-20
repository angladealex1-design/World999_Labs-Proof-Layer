#!/usr/bin/env bash
# sync-from-private.sh
# Copies the latest @veridocs/mcp and @veridocs/verify package sources from the
# private monorepo into this public repo. Run from the private monorepo root:
#
#   bash public-repo/scripts/sync-from-private.sh
#
# Then commit + tag + push. GitHub Actions handles the npm publish.

set -euo pipefail

PRIVATE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
PUBLIC_ROOT="${PRIVATE_ROOT}/public-repo"

echo "Syncing from ${PRIVATE_ROOT} → ${PUBLIC_ROOT}"

for pkg in mcp verify; do
  SRC="${PRIVATE_ROOT}/packages/${pkg}"
  DST="${PUBLIC_ROOT}/packages/${pkg}"

  if [ ! -d "$SRC" ]; then
    echo "  skip ${pkg} — source not found at ${SRC}"
    continue
  fi

  echo "  syncing packages/${pkg}"
  rm -rf "$DST"
  mkdir -p "$DST"

  # Copy source files but skip build artifacts and node_modules
  rsync -a \
    --exclude 'node_modules' \
    --exclude 'dist' \
    --exclude '.npmrc' \
    --exclude '*.log' \
    "${SRC}/" "${DST}/"
done

echo "Done. Next steps:"
echo "  cd ${PUBLIC_ROOT}"
echo "  git add . && git commit -m 'sync: pull latest packages from private monorepo'"
echo "  git tag mcp-v\$(node -p \"require('./packages/mcp/package.json').version\")"
echo "  git push origin main --tags"
