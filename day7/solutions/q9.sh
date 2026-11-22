# mock 1
kubectl label ns regulated pod-security.kubernetes.io/enforce=baseline pod-security.kubernetes.io/warn=restricted pod-security.kubernetes.io/audit=restricted --overwrite
kubectl patch deploy legacy-app -n regulated --type=json -p='[{"op":"remove","path":"/spec/template/spec/containers/0/securityContext/privileged"}]'
kubectl rollout status deploy/legacy-app -n regulated
# mock 2
for ns in team-web team-api team-data team-infra; do kubectl label ns $ns pod-security.kubernetes.io/warn=baseline --overwrite; done
for ns in team-web team-api team-data team-infra; do echo "== $ns"; kubectl rollout restart deploy -n $ns; done
kubectl label ns team-web compliance=non-compliant; kubectl label ns team-data compliance=non-compliant
