argocd app create guestbook --repo https://github.com/argoproj/argocd-example-apps.git --path guestbook \
  --dest-server https://kubernetes.default.svc --dest-namespace demo-apps \
  --sync-policy automated --auto-prune --sync-option CreateNamespace=true
argocd app sync guestbook; argocd app get guestbook
# mock 2
argocd app create redis-cache --repo https://charts.bitnami.com/bitnami --helm-chart redis --revision 25.5.0 \
  --dest-server https://kubernetes.default.svc --dest-namespace cache-system \
  --sync-policy automated --self-heal --sync-option CreateNamespace=true \
  --helm-set architecture=standalone --helm-set auth.enabled=false \
  --helm-set master.service.type=NodePort --helm-set master.service.nodePorts.redis=30379
argocd app sync redis-cache; kubectl get svc -n cache-system
