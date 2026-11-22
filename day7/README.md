# Day 7 — speed day (60 min)

    cd cnpe_practice && git pull && cd day7 && bash 00-install.sh && source ~/.bashrc && source login.sh

Rule: these are the questions you must bank in 3-4 min. Imperative where possible, YAML from the notes only
when imperative can't express it (LimitRange, PVC+Pod). No `k explain`. Verify once, move on.

| Min | Do |
|---|---|
| 0-6 | install (slow). Read the imperative cheats below while waiting |
| 6-14 | Day-6 warm-up: Istio canary Rollout from blank into warmup.yaml, timer 5. diff ../day6/solutions/q16b.yaml |
| 14-22 | Q3 timer 4 (argocd CLI). Then Q6b timer 3 (one `k create quota` line + 9-line LimitRange) |
| 22-30 | Q8 timer 4 (k get sc first). Q9 timer 3 |
| 30-35 | break |
| 35-50 | Q6 timer 3. Q8b timer 4. Q9b timer 3. Q14 timer 2 |
| 50-58 | Q3b timer 5 (Helm app via CLI with --helm-set; don't wait for the pod) |
| 58-60 | four lines |

## Imperative cheats
argocd app create NAME --repo URL --path P --dest-server https://kubernetes.default.svc --dest-namespace NS \
  --sync-policy automated --auto-prune --self-heal --sync-option CreateNamespace=true
argocd app create NAME --repo https://charts.bitnami.com/bitnami --helm-chart redis --revision 25.5.0 ... --helm-set k=v
argocd app sync NAME ; argocd app get NAME
k create quota NAME -n NS --hard=pods=8,requests.cpu=2,limits.cpu=4,requests.memory=2Gi,limits.memory=4Gi
k create quota NAME -n NS --hard=count/deployments.apps=5,services=3,persistentvolumeclaims=4,requests.storage=10Gi
k label ns NS pod-security.kubernetes.io/enforce=baseline pod-security.kubernetes.io/warn=restricted pod-security.kubernetes.io/audit=restricted --overwrite
k patch deploy X -n NS --type=json -p='[{"op":"remove","path":"/spec/template/spec/containers/0/securityContext/privileged"}]'
k rollout restart deploy -n NS            # watch for "Warning: would violate PodSecurity"
k set resources deploy X -n NS --requests=cpu=200m,memory=256Mi ; k scale deploy X -n NS --replicas=1
k annotate ns NS k=v ; k label ns NS k=v
k create deploy X -n NS --image=busybox:1.37 --dry-run=client -o yaml > d.yaml   # then add command + volume
PVC = 6 lines; pod volume = volumes[] + volumeMounts[]. WaitForFirstConsumer: Bound only after the pod schedules.

## Skeletons that have NO imperative command (type from here, 6-9 lines each)
PVC:
    apiVersion: v1
    kind: PersistentVolumeClaim
    metadata: {name: X, namespace: NS}
    spec:
      accessModes: [ReadWriteOnce]
      storageClassName: archive          # pick by RECLAIMPOLICY column of `k get sc`
      resources: {requests: {storage: 8Gi}}
LimitRange:
    apiVersion: v1
    kind: LimitRange
    metadata: {name: X, namespace: NS}
    spec:
      limits:
      - type: Container
        max: {cpu: "1", memory: 1Gi}
        min: {cpu: 50m, memory: 64Mi}
        maxLimitRequestRatio: {cpu: "4"}
        # or: default: {cpu: 250m, memory: 256Mi}   defaultRequest: {cpu: 100m, memory: 128Mi}
Quota keys: pods, services, persistentvolumeclaims, requests.cpu, limits.cpu, requests.memory, limits.memory,
            requests.storage, count/deployments.apps, count/jobs.batch   (non-core kinds need .group)
Pod volume: volumes: [{name: v, persistentVolumeClaim: {claimName: X}}]  +  volumeMounts: [{name: v, mountPath: /p}]
