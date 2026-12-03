#!/bin/sh
# Start the metric-analysis MCP profile on stdio for Cursor.
set -eu
ROOT=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
cd "$ROOT"

if [ ! -x "$ROOT/.venv/bin/zabbix-mcp-server" ]; then
  echo "zabbix-mcp-server is not installed." >&2
  echo "Run: python3 -m venv .venv && .venv/bin/pip install -e ." >&2
  exit 1
fi

if [ ! -f "$ROOT/.env" ]; then
  echo "Missing .env. Copy .env.example to .env and set ZABBIX_URL and ZABBIX_API_TOKEN." >&2
  exit 1
fi

set -a
# shellcheck disable=SC1091
. "$ROOT/.env"
set +a

exec "$ROOT/.venv/bin/zabbix-mcp-server" --config "$ROOT/config.metrics.toml" --transport stdio
