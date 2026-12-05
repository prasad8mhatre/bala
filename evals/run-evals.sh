#!/usr/bin/env bash
# BALA Automated Evaluation Harness
# Validates both the BALA skill repository and any BALA-built Linux app across 8 quality gates:
#   Gate 1: BALA repository & 22-skill structural integrity
#   Gate 2: Zero-warning compilation & artifact installation
#   Gate 3: Pure-Rust core unit tests
#   Gate 4: In-app --selftest behavioral & shortcut audit
#   Gate 5: Multi-theme GSK snapshots (light, dark, and live Omarchy theme)
#   Gate 6: 4 px layout grid static lint & runtime widget bounds verification
#   Gate 7: Agent CLI & stdio MCP JSON-RPC 2.0 live evaluation (when supported by app)
#   Gate 8: Performance & binary size telemetry (CLI startup latency, stripped binary size)
#
# Usage: ./evals/run-evals.sh <path-to-app-repo> [--json <report.json>]
set -euo pipefail

BALA_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="${1:-}"
JSON_OUT=""
if [[ "${2:-}" == "--json" && -n "${3:-}" ]]; then
  JSON_OUT="$3"
fi

if [[ -z "$APP_DIR" || ! -f "$APP_DIR/Cargo.toml" ]]; then
  echo "Usage: $(basename "$0") <path-to-bala-app> [--json <report.json>]" >&2
  exit 1
fi
APP_DIR="$(cd "$APP_DIR" && pwd)"
APP_NAME="$(basename "$APP_DIR")"
APP_SLUG="$(python3 -c 'import re, sys; s = sys.argv[1]; print(re.sub(r"(?<!^)(?=[A-Z])", "-", s).lower())' "$APP_NAME")"
BIN="$HOME/.local/bin/$APP_SLUG"

export CARGO_TARGET_DIR="${CARGO_TARGET_DIR:-$HOME/.cache/bala-target/shared}"

PASS_COUNT=0
FAIL_COUNT=0
RESULTS_JSON="[]"

record_gate() {
  local gate="$1"
  local status="$2"
  local detail="$3"
  local ms="$4"
  if [[ "$status" == "PASS" ]]; then
    PASS_COUNT=$((PASS_COUNT + 1))
    printf "  [PASS] %-44s (%s ms) — %s\n" "$gate" "$ms" "$detail"
  else
    FAIL_COUNT=$((FAIL_COUNT + 1))
    printf "  [FAIL] %-44s (%s ms) — %s\n" "$gate" "$ms" "$detail"
  fi
  RESULTS_JSON="$(python3 -c '
import json, sys
arr = json.loads(sys.argv[1])
arr.append({"gate": sys.argv[2], "status": sys.argv[3], "detail": sys.argv[4], "duration_ms": int(sys.argv[5])})
print(json.dumps(arr))
' "$RESULTS_JSON" "$gate" "$status" "$detail" "$ms")"
}

now_ms() { python3 -c 'import time; print(int(time.time() * 1000))'; }

echo "========================================================================"
echo " BALA Evaluation Suite — Target App: $APP_NAME ($APP_SLUG)"
echo "========================================================================"

# Gate 1: BALA Skill Repository Integrity
t0=$(now_ms)
g1_detail="$(python3 - "$BALA_ROOT" <<'PY'
import json, os, sys
root = sys.argv[1]
with open(os.path.join(root, ".claude-plugin/plugin.json")) as f:
    plug = json.load(f)
skills = plug.get("skills", [])
assert len(skills) == 22, f"expected 22 skills, got {len(skills)}"
for rel in skills:
    sd = os.path.join(root, rel)
    sm = os.path.join(sd, "SKILL.md")
    oy = os.path.join(sd, "agents/openai.yaml")
    assert os.path.isfile(sm), f"missing {sm}"
    assert os.path.isfile(oy), f"missing {oy}"
    txt = open(sm, encoding="utf-8").read()
    assert txt.startswith("---\n"), f"missing frontmatter in {sm}"
    assert "Done when" in txt or "Done When" in txt, f"missing Done when in {sm}"
specs = [f for f in os.listdir(os.path.join(root, "specs")) if f.endswith(".md") and f != "README.md"]
assert len(specs) == 12, f"expected 12 specs, got {len(specs)}"
print(f"22 skills, 22 openai.yaml, 12 specs verified")
PY
)" && g1_ok="PASS" || g1_ok="FAIL"
record_gate "Gate 1: BALA Skill & Plugin Integrity" "$g1_ok" "${g1_detail:-check failed}" "$(( $(now_ms) - t0 ))"

# Gate 2: Zero-Warning Build & Desktop Installation
t0=$(now_ms)
if (cd "$APP_DIR" && ./build.sh --dev >/tmp/bala-eval-build.log 2>&1) && [[ -x "$BIN" ]]; then
  record_gate "Gate 2: Zero-Warning Build (-D warnings)" "PASS" "installed $BIN" "$(( $(now_ms) - t0 ))"
else
  record_gate "Gate 2: Zero-Warning Build (-D warnings)" "FAIL" "$(tail -n 1 /tmp/bala-eval-build.log)" "$(( $(now_ms) - t0 ))"
fi

# Gate 3: Pure-Rust Core Unit Tests
t0=$(now_ms)
if out="$(cargo test --manifest-path "$APP_DIR/Cargo.toml" -p "${APP_SLUG}-core" 2>&1)"; then
  summary="$(echo "$out" | grep 'test result: ok' | head -n 1 | sed 's/test result: ok. //')"
  record_gate "Gate 3: Core Unit Tests (${APP_SLUG}-core)" "PASS" "$summary" "$(( $(now_ms) - t0 ))"
else
  record_gate "Gate 3: Core Unit Tests (${APP_SLUG}-core)" "FAIL" "cargo test failed" "$(( $(now_ms) - t0 ))"
fi

# Gate 4: In-App --selftest Behavioral & Shortcut Audit
t0=$(now_ms)
if out="$(cd "$APP_DIR" && ./tools/selftest.sh 2>&1)"; then
  summary="$(echo "$out" | grep '^SELFTEST PASS' | tail -n 1)"
  record_gate "Gate 4: In-App --selftest & Shortcuts" "PASS" "${summary:-passed}" "$(( $(now_ms) - t0 ))"
else
  record_gate "Gate 4: In-App --selftest & Shortcuts" "FAIL" "$(echo "$out" | grep '^FAIL' | head -n 1)" "$(( $(now_ms) - t0 ))"
fi

# Gate 5: Light, Dark & Live Omarchy Snapshots
t0=$(now_ms)
if out="$(cd "$APP_DIR" && ./tools/snap.sh --accent omarchy 2>&1)"; then
  shot_count="$(echo "$out" | grep -c '^SNAPSHOT /' || true)"
  record_gate "Gate 5: Light/Dark/Omarchy Snapshots" "PASS" "${shot_count} PNGs rendered via GSK" "$(( $(now_ms) - t0 ))"
else
  record_gate "Gate 5: Light/Dark/Omarchy Snapshots" "FAIL" "snapshot failed" "$(( $(now_ms) - t0 ))"
fi

# Gate 6: 4 px Grid Static Lint & Runtime Bounds Probe
t0=$(now_ms)
if lint_out="$(cd "$APP_DIR" && ./tools/grid-lint.sh 2>&1)" && layout_out="$(cd "$APP_DIR" && ./tools/check-layout.sh 2>&1)"; then
  layout_pass="$(echo "$layout_out" | grep -c '^PASS ' || true)"
  record_gate "Gate 6: 4 px Grid Lint & Layout Bounds" "PASS" "grid-lint PASS, ${layout_pass} layout files PASS" "$(( $(now_ms) - t0 ))"
else
  record_gate "Gate 6: 4 px Grid Lint & Layout Bounds" "FAIL" "${lint_out} ${layout_out}" "$(( $(now_ms) - t0 ))"
fi

# Gate 7: Agent CLI & MCP Server Protocol Eval (if binary supports `mcp` / `status`)
t0=$(now_ms)
if "$BIN" --help 2>&1 | grep -q "mcp"; then
  EVAL_DB="/tmp/${APP_SLUG}-eval-mcp-$$.db"
  rm -f "$EVAL_DB" "${EVAL_DB}-wal" "${EVAL_DB}-shm"
  mcp_detail="$(APP_STORE="$EVAL_DB" APP_SEED=1 python3 - "$BIN" <<'PY'
import json, subprocess, sys
bin_path = sys.argv[1]
status_out = subprocess.check_output([bin_path, "status", "--json"], text=True)
st = json.loads(status_out)
assert "items_total" in st or "projects" in st, f"unexpected status JSON: {st}"

reqs = "\n".join([
    json.dumps({"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"protocolVersion": "2024-11-05", "capabilities": {}, "clientInfo": {"name": "bala-eval", "version": "1.0"}}}),
    json.dumps({"jsonrpc": "2.0", "id": 2, "method": "tools/list", "params": {}}),
]) + "\n"
proc = subprocess.run([bin_path, "mcp"], input=reqs, text=True, capture_output=True, check=True)
lines = [json.loads(l) for l in proc.stdout.strip().splitlines() if l.strip()]
tools = lines[1]["result"]["tools"]
assert len(tools) >= 4, f"expected >=4 MCP tools, got {len(tools)}"
print(f"CLI JSON ok + MCP stdio verified ({len(tools)} tools)")
PY
  )" && g7_ok="PASS" || g7_ok="FAIL"
  rm -f "$EVAL_DB" "${EVAL_DB}-wal" "${EVAL_DB}-shm"
  record_gate "Gate 7: Agent CLI & MCP Server Eval" "$g7_ok" "${mcp_detail:-MCP check failed}" "$(( $(now_ms) - t0 ))"
else
  record_gate "Gate 7: Agent CLI (--version/--help)" "PASS" "$("$BIN" --version | tr -d '\n')" "$(( $(now_ms) - t0 ))"
fi

# Gate 8: Cold CLI Startup Latency & Binary Footprint
t0=$(now_ms)
perf_detail="$(python3 - "$BIN" <<'PY'
import os, subprocess, sys, time
b = sys.argv[1]
samples = []
for _ in range(5):
    s = time.perf_counter()
    subprocess.run([b, "--version"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, check=True)
    samples.append((time.perf_counter() - s) * 1000.0)
median_ms = sorted(samples)[len(samples)//2]
size_mb = os.path.getsize(b) / (1024 * 1024)
assert median_ms < 100.0, f"CLI cold start {median_ms:.1f} ms >= 100 ms"
print(f"median cold start {median_ms:.1f} ms, binary {size_mb:.2f} MB")
PY
)" && g8_ok="PASS" || g8_ok="FAIL"
record_gate "Gate 8: Startup Latency & Binary Size" "$g8_ok" "${perf_detail:-perf failed}" "$(( $(now_ms) - t0 ))"

echo "------------------------------------------------------------------------"
echo " Summary: ${PASS_COUNT} passed, ${FAIL_COUNT} failed"
echo "========================================================================"

if [[ -n "$JSON_OUT" ]]; then
  python3 -c '
import json, sys
with open(sys.argv[1], "w", encoding="utf-8") as f:
    json.dump({"app": sys.argv[2], "passed": int(sys.argv[3]), "failed": int(sys.argv[4]), "gates": json.loads(sys.argv[5])}, f, indent=2)
' "$JSON_OUT" "$APP_NAME" "$PASS_COUNT" "$FAIL_COUNT" "$RESULTS_JSON"
  echo "Wrote JSON eval report to $JSON_OUT"
fi

exit $(( FAIL_COUNT > 0 ? 1 : 0 ))
