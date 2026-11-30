#!/bin/bash
# Usage : bash scripts/report.sh (genere artifacts/pipeline-report.txt)
mkdir -p artifacts
OUT=artifacts/pipeline-report.txt
STAGES=artifacts/stages.txt
GLOBAL=PASSED
{
  echo "===== RAPPORT DE PIPELINE ====="
  echo "Job     : ${JOB_NAME:-local}"
  echo "Build   : #${BUILD_NUMBER:-0}"
  echo "Date    : $(date '+%Y-%m-%d %H:%M:%S %Z')"
  echo "Branche : ${BRANCH_NAME:-inconnue}"
  echo "PR      : ${CHANGE_ID:-aucune}"
  echo "Tag     : ${TAG_NAME:-aucun}"
  echo "Commit  : $(git rev-parse --short HEAD 2>/dev/null || echo inconnu)"
  echo
  echo "--- Statut des stages ---"
  for S in Checkout Setup Build Run SmokeTest; do
    R=$(grep "^$S:" "$STAGES" 2>/dev/null | tail -n 1 | cut -d: -f2)
    R=${R:-NOT_RUN}
    [ "$R" = "PASSED" ] || GLOBAL=FAILED
    printf '%-10s : %s\n' "$S" "$R"
  done
  echo
  echo "RESULTAT GLOBAL : $GLOBAL"
} > "$OUT"
cat "$OUT"