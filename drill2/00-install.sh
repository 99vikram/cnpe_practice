#!/bin/bash
# Drill 2: Argo Workflows + Tekton (reuse day1/day2 scripts) + fixtures for Q5 Q6 Q7 Q9 Q12 Q13 Q14. ~8 min.
set -e
cd ../day1 && bash 00-install-argo.sh && cd ../drill2
cd ../day2 && bash 00-install-tekton.sh && cd ../drill2
kubectl apply -f 01-fixtures.yaml
echo "waiting for grafana + prometheus..."
kubectl -n monitoring wait --for=condition=Available deploy --all --timeout=300s
grep -q "alias k=" ~/.bashrc || echo "alias k=kubectl" >> ~/.bashrc
cp cluster-health-dashboard.json /root/ 2>/dev/null || true
echo; kubectl get svc -n monitoring; kubectl get deploy -n regulated -n tracing 2>/dev/null; kubectl get ns | grep -E "team-billing|retail|regulated|tracing"
echo "READY. Grafana: http://localhost:30081 (admin / prom-operator). Run: cat README.md"
