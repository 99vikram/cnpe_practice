kubectl label namespace regulated pod-security.kubernetes.io/enforce=baseline pod-security.kubernetes.io/warn=restricted pod-security.kubernetes.io/audit=restricted --overwrite
kubectl patch deployment legacy-app -n regulated --type=json -p='[{"op":"remove","path":"/spec/template/spec/containers/0/securityContext/privileged"}]'
kubectl rollout status deployment/legacy-app -n regulated
