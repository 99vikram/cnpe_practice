#!/bin/bash
# Day 7: Argo CD + storage classes + PSS fixtures. ~5 min. Safe to re-run.
set -e
kubectl create ns argocd 2>/dev/null || true
kubectl apply --server-side -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
curl -sLo /tmp/argocd https://github.com/argoproj/argo-cd/releases/latest/download/argocd-linux-amd64
chmod +x /tmp/argocd && sudo mv /tmp/argocd /usr/local/bin/argocd
kubectl apply -f https://raw.githubusercontent.com/rancher/local-path-storage/master/deploy/local-path-storage.yaml
kubectl apply -f 01-fixtures.yaml
echo "waiting for argocd..."
kubectl -n argocd wait --for=condition=Available deploy --all --timeout=400s
kubectl -n argocd patch svc argocd-server -p '{"spec":{"type":"NodePort","ports":[{"name":"http","port":80,"targetPort":8080,"nodePort":30080},{"name":"https","port":443,"targetPort":8080,"nodePort":30443}]}}'
grep -q "alias k=" ~/.bashrc || echo "alias k=kubectl" >> ~/.bashrc
PW=$(kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d)
cat > login.sh <<L
argocd login localhost:30080 --username admin --password '$PW' --insecure --plaintext
L
echo "ARGOCD admin password: $PW   (source login.sh)"
kubectl get sc; echo "READY. Run: cat README.md"
