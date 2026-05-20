#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUT_DIR="$ROOT_DIR/references/agents_pdfs"
mkdir -p "$OUT_DIR"

# id|slug (slug used as filename prefix for readability)
PAPERS=(
  "2210.03629|react"
  "2302.04761|toolformer"
  "2303.11366|reflexion"
  "2305.16291|voyager"
  "2308.08155|autogen"
  "2312.14034|survey-autonomous-agents"
  "2402.01680|rise-and-potential"
  "2503.16416|survey-eval-agents"
  "2504.19678|reasoning-to-autonomous-agents"
  "2507.21504|benchmarking-survey"
  "2605.06716|memory-mechanisms-survey"
  "2605.12729|agents-for-aiops-survey"
)

fetch_one() {
  local id="$1"
  local dest="$2"
  local url="$3"
  if curl -fL --connect-timeout 20 --max-time 120 "$url" -o "$dest.tmp" >/dev/null 2>&1; then
    if head -c 4 "$dest.tmp" | grep -q "%PDF"; then
      mv "$dest.tmp" "$dest"
      echo "OK   $id <- $url"
      return 0
    fi
  fi
  rm -f "$dest.tmp"
  return 1
}

SUCCESS=0
FAIL=0

for item in "${PAPERS[@]}"; do
  id="${item%%|*}"
  slug="${item##*|}"
  dest="$OUT_DIR/${id}_${slug}.pdf"

  if [[ -s "$dest" ]]; then
    echo "SKIP $id (exists)"
    continue
  fi

  urls=(
    "https://arxiv.org/pdf/${id}.pdf"
    "https://export.arxiv.org/pdf/${id}.pdf"
    "https://arxiv.org/pdf/${id}"
  )

  got=0
  for u in "${urls[@]}"; do
    if fetch_one "$id" "$dest" "$u"; then
      got=1
      SUCCESS=$((SUCCESS+1))
      break
    fi
  done

  if [[ "$got" -eq 0 ]]; then
    echo "FAIL $id"
    FAIL=$((FAIL+1))
  fi

done

echo "----"
echo "Downloaded: $SUCCESS"
echo "Failed:     $FAIL"
if [[ "$FAIL" -gt 0 ]]; then
  exit 2
fi
