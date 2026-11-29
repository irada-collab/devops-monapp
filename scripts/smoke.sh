#!/bin/bash
# Usage : bash scripts/smoke.sh [nom_du_conteneur]
CONTAINER=${1:-monapp-test}
mkdir -p artifacts
for i in $(seq 1 10); do
RESPONSE=$(docker exec "$CONTAINER" wget -qOhttp://127.0.0.1:3000/health 2>/dev/null)
if echo "$RESPONSE" | grep -q '"status":"ok"'; then
echo "SMOKE: PASSED (essai $i) - reponse: $RESPONSE" | tee
artifacts/smoke-result.txt
exit 0
fi
echo "Essai $i/10 : /health pas encore OK"
sleep 2
done
echo "SMOKE: FAILED - derniere reponse: ${RESPONSE:-aucune}" | tee
artifacts/smoke-result.txt
docker logs "$CONTAINER" 2>&1 | tail -n 20 | tee -a artifacts/smokeresult.txt
exit 1
