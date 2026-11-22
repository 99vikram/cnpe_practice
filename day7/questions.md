# Day 7: speed questions. Timer per question is the TARGET, not a cap. Verify each with ONE command.

## Q3 (mock 1) Argo CD guestbook — 4 min
Application guestbook: repo https://github.com/argoproj/argocd-example-apps.git path guestbook,
destination https://kubernetes.default.svc namespace demo-apps, automated sync with prune, namespace auto-created.
Verify: argocd app get guestbook  (Synced/Healthy) ; k get deploy -n demo-apps

## Q3b (mock 2) Argo CD Helm chart — 5 min
Application redis-cache: repo https://charts.bitnami.com/bitnami chart redis revision 25.5.0, namespace cache-system,
helm values architecture=standalone auth.enabled=false master.service.type=NodePort master.service.nodePorts.redis="30379",
automated with self-heal. (Pod may stay Pending on this box; graded on the Application + NodePort, not the pod.)
Verify: argocd app get redis-cache ; k get svc -n cache-system

## Q6 (mock 1) LimitRange bounds + object quota — 3 min
team-billing: LimitRange team-billing-limits (Container max 1 CPU/1Gi, min 50m/64Mi, maxLimitRequestRatio cpu 4);
ResourceQuota team-billing-quota (5 Deployments, 3 Services, 4 PVCs, requests.storage 10Gi).
Verify: k describe limitrange,quota -n team-billing

## Q6b (mock 2) LimitRange defaults + quota — 3 min
team-api: LimitRange team-api-limits default 250m/256Mi, defaultRequest 100m/128Mi;
ResourceQuota team-api-quota pods 8, requests.cpu 2, limits.cpu 4, requests.memory 2Gi, limits.memory 4Gi.

## Q8 (mock 1) Retain PVC + writer — 4 min
storage-lab: PVC ledger-archive 8Gi RWO on the class with reclaim Retain; Deployment ledger-writer 1 replica
busybox:1.37 command ["/bin/sh","-c","while true; do date >> /var/lib/ledger/audit.log; sleep 30; done"]
mounting it at /var/lib/ledger. PVC must be Bound.
Verify: k get pvc,pod -n storage-lab

## Q8b (mock 2) Two PVCs one Pod — 4 min
storage-lab: PVC app-data (fast, RWO, 5Gi), PVC backup-store (archive, RWO, 20Gi); Pod data-processor busybox:1.37
command ["/bin/sh","-c","sleep 10800"] mounting app-data at /data/active and backup-store at /data/backup.

## Q9 (mock 1) PSS enforce + remediate — 3 min
regulated: enforce baseline, warn+audit restricted. legacy-app violates baseline: fix without changing the image.
Verify: k get ns regulated --show-labels ; k rollout status deploy/legacy-app -n regulated

## Q9b (mock 2) PSS warn audit — 3 min
team-web, team-api, team-data, team-infra: warn=baseline on all four, restart their deployments, label the violating
namespaces compliance=non-compliant (and only those).
Verify: k get ns -l compliance=non-compliant

## Q14 (both mocks) OpenCost — 2 min, commands only (no OpenCost here)
Pretend the API said: highest = payments in retail-checkout, lowest = catalog-cache in retail-catalog.
Mock 1: echo the ns into /root/highest-cost-ns.txt; set requests 200m/256Mi on payments; annotate lowest ns cost-report=reviewed.
Mock 2: scale highest deployment to 1; label lowest ns cost-tier=economy.
Write the 5 commands into opencost.sh; diff solutions/q14.sh
