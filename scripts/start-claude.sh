#!/usr/bin/env bash
# Start the local FreeLLMAPI server (if not already running), ensure Claude Code
# is configured against it, and optionally launch `claude`.
# Usage:
#   ./scripts/start-claude.sh [--setup-only] [claude args...]

set -euo pipefail

project_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_root"

setup_only=false
if [[ "${1:-}" == "--setup-only" ]]; then
  setup_only=true
  shift
fi

if [[ ! -f .env ]]; then
  encryption_key="$(node -e "process.stdout.write(require('node:crypto').randomBytes(32).toString('hex'))")"
  umask 077
  printf 'ENCRYPTION_KEY=%s\nPORT=3001\n' "$encryption_key" > .env
  echo 'Created .env with a new ENCRYPTION_KEY.'
fi

port="$(grep -E '^PORT=' .env | tail -n1 | cut -d= -f2- | tr -d '[:space:]' || true)"
port="${port:-3001}"
base_url="http://localhost:${port}"
health_url="http://127.0.0.1:${port}/"

if [[ ! -d node_modules ]]; then
  echo 'Installing dependencies...'
  npm install --no-audit --no-fund
fi

if [[ ! -f server/dist/index.js || ! -f cli/dist/index.js ]]; then
  echo 'Building FreeLLMAPI...'
  npm run build
fi

if ! curl -fsS -o /dev/null "$health_url" 2>/dev/null; then
  mkdir -p server/data
  log_file="$project_root/server/data/server.log"
  echo "Starting FreeLLMAPI server on ${base_url} (logs: ${log_file})..."
  nohup node server/dist/index.js >>"$log_file" 2>&1 &
  for _ in $(seq 1 30); do
    if curl -fsS -o /dev/null "$health_url" 2>/dev/null; then
      break
    fi
    sleep 1
  done
  if ! curl -fsS -o /dev/null "$health_url" 2>/dev/null; then
    echo "Server did not become ready in time. Check $log_file" >&2
    exit 1
  fi
fi

db_path="${FREEAPI_DB_PATH:-$project_root/server/data/freeapi.db}"
unified_key="$(
  node --input-type=module - "$db_path" <<'NODE'
import { DatabaseSync } from 'node:sqlite';
const db = new DatabaseSync(process.argv[2], { readOnly: true });
const row = db.prepare("SELECT value FROM settings WHERE key = 'unified_api_key'").get();
if (!row?.value) {
  console.error('unified_api_key not found in database');
  process.exit(1);
}
process.stdout.write(row.value);
NODE
)"

node cli/dist/index.js setup-claude --url "$base_url" --api-key "$unified_key"

if [[ "$setup_only" == true ]]; then
  echo "FreeLLMAPI is running at ${base_url} and Claude Code is connected."
  exit 0
fi

exec claude "$@"
