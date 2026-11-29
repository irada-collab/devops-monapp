#!/bin/bash
# Usage : bash scripts/smoke.sh [conteneur] [label]
CONTAINER=${1:-monapp-test}
LABEL=${2:-default}
OUT=artifacts/smoke-result.txt
mkdir -p artifacts
for i in $(seq 1 10); do
  RESPONSE=$(docker exec "$CONTAINER" wget -qO- http://127.0.0.1:3000/health 2>/dev/null)
  if echo "$RESPONSE" | grep -q '"status":"ok"'; then
    echo "SMOKE [$LABEL]: PASSED (essai $i) - reponse: $RESPONSE" | tee -a "$OUT"
    exit 0
  fi
  echo "Essai $i/10 : /health pas encore OK"
  sleep 2
done
echo "SMOKE [$LABEL]: FAILED - derniere reponse: ${RESPONSE:-aucune}" | tee -a "$OUT"
docker logs "$CONTAINER" 2>&1 | tail -n 20 | tee -a "$OUT"
exit 1#!/bin/bash
# Usage : bash scripts/smoke.sh [conteneur] [label]
CONTAINER=${1:-monapp-test}
LABEL=${2:-default}
OUT=artifacts/smoke-result.txt
mkdir -p artifacts
for i in $(seq 1 10); do
  RESPONSE=$(docker exec "$CONTAINER" wget -qO- http://127.0.0.1:3000/health 2>/dev/null)
  if echo "$RESPONSE" | grep -q '"status":"ok"'; then
    echo "SMOKE [$LABEL]: PASSED (essai $i) - reponse: $RESPONSE" | tee -a "$OUT"
    exit 0
  fi
  echo "Essai $i/10 : /health pas encore OK"
  sleep 2
done
echo "SMOKE [$LABEL]: FAILED - derniere reponse: ${RESPONSE:-aucune}" | tee -a "$OUT"
docker logs "$CONTAINER" 2>&1 | tail -n 20 | tee -a "$OUT"
exit 1