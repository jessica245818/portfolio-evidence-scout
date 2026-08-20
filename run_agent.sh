#!/bin/zsh
set -eu

AGENT_DIR="${0:A:h}"
CODEX_BIN="${CODEX_BIN:-/Applications/ChatGPT.app/Contents/Resources/codex}"
RUN_STAMP="$(date +%Y%m%d_%H%M%S)"
REPORT="$AGENT_DIR/outputs/review_packet_$RUN_STAMP.md"
TRANSCRIPT="$AGENT_DIR/outputs/raw_run_$RUN_STAMP.txt"

mkdir -p "$AGENT_DIR/outputs"

if [[ ! -x "$CODEX_BIN" ]]; then
  print -u2 -- "Codex executable not found at: $CODEX_BIN"
  print -u2 -- "Set CODEX_BIN to your Codex CLI path and rerun."
  exit 1
fi

PROMPT='Run the Portfolio Evidence Scout on https://github.com/jessica245818/jessica-portfolio using branch main. Check whether the current public-facing copy is supported by the repository evidence and whether a portfolio case-study update is justified. Use the exact read-only curl retrieval method defined in AGENTS.md. Complete the full loop without asking me to edit anything mid-run.'

print -r -- "PORTFOLIO EVIDENCE SCOUT — RAW MVP RUN"
print -r -- "Started: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
print -r -- "Repository: jessica245818/jessica-portfolio"
print -r -- "Request: $PROMPT"
print -r -- ""

"$CODEX_BIN" exec \
  --cd "$AGENT_DIR" \
  --sandbox danger-full-access \
  --skip-git-repo-check \
  --color never \
  --output-last-message "$REPORT" \
  "$PROMPT" 2>&1 | tee "$TRANSCRIPT"

print -r -- ""
print -r -- "Report saved: $REPORT"
print -r -- "Raw transcript saved: $TRANSCRIPT"
