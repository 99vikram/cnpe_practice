# Drill 1 (after mock KodeKloud 2). Box: day2 install (Tekton). Everything else is writing-only.
# NOUN CHECK before every apply: every name, namespace, exact string, version, true/false from the task
# must appear in your file. Finger on each noun; grep for it. If a name is not given, it exists in the
# cluster: k get <kind> -n <ns>.

## Q7a Tekton (8 min) — done: copy-a-sibling move worked. runAfter: [clone, build].

## Q5b Argo DAG from blank (6 min)  [solutions: ../day1/solutions/q5b.yaml]
In namespace argo, create release-workflow.yaml, generateName release-pipeline-, DAG on alpine:3.20:
lint (no deps, prints "lint completed"); unit-test and security-scan after lint; publish after both.
Each prints "<name> completed". Submit.
Nouns: argo, release-pipeline-, alpine:3.20, "lint completed", unit-test, security-scan, publish.

## Q3b Argo CD Helm (4 min, write the command into argocd.sh) [solutions: ../day7/solutions/q3.sh]
Application redis-cache: repo https://charts.bitnami.com/bitnami chart redis revision 25.5.0, namespace
cache-system, values architecture=standalone auth.enabled=false master.service.type=NodePort
master.service.nodePorts.redis=30379, sync policy automated with self-heal.
Nouns: automated, self-heal, CreateNamespace=true (lowercase), 25.5.0, cache-system, 30379.

## Q1b Gatekeeper (4 min, write) [solutions: ../day5/solutions/q1b.yaml]
Template disallowedtags exists. Constraint block-latest-tag blocking tag latest on Pods in gatekeeper-apps.
Nouns: DisallowedTags (kind from template), block-latest-tag, gatekeeper-apps (in match.namespaces), latest.

## Q16b Rollout canary + Istio (5 min, write) [solutions: ../day6/solutions/q16b.yaml]
Partial file has canaryService/stableService. Add workloadRef to Deployment demo-app, trafficRouting via
Istio VirtualService (name: look it up — `k get virtualservice -n progressive`), route primary,
steps 20 / pause 30s / 50 / pause 30s / 100.
Nouns: demo-app, virtualServices (plural, list), primary, 20, 30s, 50, 100.

## Q12 Grafana API (8 min, write into grafana.sh) [solutions: notes page 23, mock 2 Q12]
Datasource prometheus-metrics -> http://kube-prometheus-stack-prometheus.monitoring:9090 ; dashboard
"Pod Metrics" with one gauge panel "Total Running Pods", query sum(kube_pod_info), using that datasource.
Grafana at localhost:30081, admin / prom-operator. Two curl -X POST calls: /api/datasources and /api/dashboards/db.
Nouns: prometheus-metrics, Pod Metrics, Total Running Pods, sum(kube_pod_info), gauge.
