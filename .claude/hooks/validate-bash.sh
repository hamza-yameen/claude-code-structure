#!/usr/bin/env bash
# .claude/hooks/validate-bash.sh
#
# PreToolUse hook — runs before every Bash command Claude executes.
# This script receives the proposed command via STDIN as JSON:
#   { "tool_name": "Bash", "tool_input": { "command": "..." } }
#
# Exit 0  → allow the command to run
# Exit 1  → block the command (Claude will see the error message)
# Exit 2  → block with a custom message printed to Claude
#
# Documentation: https://docs.anthropic.com/claude-code/hooks

set -euo pipefail

# ── Read the hook input from STDIN ──────────────────────────────────────────
INPUT=$(cat)
COMMAND=$(echo "$INPUT" | python3 -c "
import sys, json
data = json.load(sys.stdin)
print(data.get('tool_input', {}).get('command', ''))
" 2>/dev/null || echo "")

# ── Logging ─────────────────────────────────────────────────────────────────
LOG_FILE=".claude/hooks/hook.log"
mkdir -p "$(dirname "$LOG_FILE")"
echo "[$(date -u +"%Y-%m-%dT%H:%M:%SZ")] COMMAND: $COMMAND" >> "$LOG_FILE"

# ── Blocked Command Patterns ─────────────────────────────────────────────────
# These patterns are ALWAYS blocked, regardless of settings.json allowances.

BLOCKED_PATTERNS=(
  "rm -rf /"
  "rm -rf ~"
  "rm -rf \$HOME"
  "> /dev/sda"
  "dd if=/dev/zero"
  "mkfs\."
  "curl.*\| *bash"
  "curl.*\| *sh"
  "wget.*\| *bash"
  "wget.*\| *sh"
  "chmod 777 /"
  "sudo rm -rf"
  ":\(\)\{:|:&\};:"     # Fork bomb
  "base64 -d.*\| *bash"
)

for pattern in "${BLOCKED_PATTERNS[@]}"; do
  if echo "$COMMAND" | grep -qE "$pattern"; then
    echo "🚫 BLOCKED: Command matches forbidden pattern: '$pattern'" >&2
    echo "Command: $COMMAND" >&2
    echo "[$(date -u +"%Y-%m-%dT%H:%M:%SZ")] BLOCKED pattern='$pattern' cmd='$COMMAND'" >> "$LOG_FILE"
    exit 2
  fi
done

# ── Production Guard ──────────────────────────────────────────────────────────
# Block destructive operations against production resources.

PROD_INDICATORS=("production" "prod-db" "prod_db" "prod-cluster")
DESTRUCTIVE_PATTERNS=("DROP TABLE" "DELETE FROM" "TRUNCATE" "kubectl delete" "aws ec2 terminate")

for indicator in "${PROD_INDICATORS[@]}"; do
  if echo "$COMMAND" | grep -qi "$indicator"; then
    for destructive in "${DESTRUCTIVE_PATTERNS[@]}"; do
      if echo "$COMMAND" | grep -qi "$destructive"; then
        echo "🚨 BLOCKED: Destructive command targeting production environment!" >&2
        echo "Command: $COMMAND" >&2
        echo "Please run this manually after explicit review." >&2
        echo "[$(date -u +"%Y-%m-%dT%H:%M:%SZ")] PROD_BLOCKED cmd='$COMMAND'" >> "$LOG_FILE"
        exit 2
      fi
    done
  fi
done

# ── Secret Leak Guard ────────────────────────────────────────────────────────
# Warn if a command appears to be echoing or printing sensitive values.

SECRET_PATTERNS=("echo.*password" "echo.*secret" "echo.*api_key" "echo.*token" "printenv.*KEY" "printenv.*SECRET")

for pattern in "${SECRET_PATTERNS[@]}"; do
  if echo "$COMMAND" | grep -qiE "$pattern"; then
    echo "⚠️  WARNING: Command may expose sensitive values. Proceeding with caution." >&2
    echo "[$(date -u +"%Y-%m-%dT%H:%M:%SZ")] SECRET_WARN cmd='$COMMAND'" >> "$LOG_FILE"
    # Allow but log — change exit 0 to exit 2 to block entirely
    break
  fi
done

# ── Allow ────────────────────────────────────────────────────────────────────
echo "[$(date -u +"%Y-%m-%dT%H:%M:%SZ")] ALLOWED cmd='$COMMAND'" >> "$LOG_FILE"
exit 0
