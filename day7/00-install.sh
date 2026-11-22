#!/bin/bash
# Day 7: Argo CD + storage classes + PSS fixtures. ~5 min on killercoda. Safe to re-run.
# No set -e: slow boxes make waits time out; every step is retried or tolerated.
kubectl create ns argocd 2>/dev/null || true
kubectl apply --server-side -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
# plain HTTP on the server + NodePort 30080, BEFORE pods start so no restart is needed
kubectl -n argocd patch cm argocd-cmd-params-cm -p '{"data":{"server.insecure":"true"}}'
kubectl -n argocd patch svc argocd-server -p '{"spec":{"type":"NodePort","ports":[{"name":"http","port":80,"targetPort":8080,"nodePort":30080}]}}'
kubectl -n argocd rollout restart deploy argocd-server
curl -sLo /tmp/argocd https://github.com/argoproj/argo-cd/releases/latest/download/argocd-linux-amd64
chmod +x /tmp/argocd && sudo mv /tmp/argocd /usr/local/bin/argocd
kubectl apply -f https://raw.githubusercontent.com/rancher/local-path-storage/master/deploy/local-path-storage.yaml
kubectl apply -f 01-fixtures.yaml
grep -q "alias k=" ~/.bashrc || echo "alias k=kubectl" >> ~/.bashrc
echo "waiting for argocd-server (can take 3-5 min here)..."
kubectl -n argocd rollout status deploy argocd-server --timeout=600s
# initial admin password appears once the server is up; retry until it exists
for i in $(seq 1 30); do
  PW=$(kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' 2>/dev/null | base64 -d)
  [ -n "$PW" ] && break; sleep 10
done
echo "argocd login localhost:30080 --username admin --password \"$PW\" --insecure --plaintext" > login.sh
echo; echo "ARGOCD admin password: $PW"
echo "UI: http://<node-ip>:30080   CLI: source login.sh"
kubectl get sc; echo "READY. Run: cat README.md"
