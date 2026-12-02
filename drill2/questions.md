# Drill 2 — the seven, from the notebook only. Timer per item. Reset line before each. Diff after.

## 1. Q5 WorkflowTemplate + submit — timer 4
Reset: k delete wftmpl deploy-template -n argo; k delete deploy portal -n self-service; rm -f deploy-template.yaml
WorkflowTemplate deploy-template in argo, params app-name target-namespace replicas image, bitnami/kubectl:latest
creating a Deployment. Apply, then submit --from with portal / self-service / 3 / nginx:1.27.
Verify: k get wf -n argo ; k get deploy portal -n self-service
Diff: solutions/q5.yaml

## 2. Q7 Task + when entry — timer 5
Reset: k delete task deploy -n ci-pipelines; k apply -f ../day2/01-fixtures.yaml; k delete deploy app -n staging
Task deploy (param namespace, workspace source, kubectl apply script). Pipeline entry after build, when clone's
target-env is staging, namespace = that result. tkn pipeline start with the PVC workspace.
Verify: k get pr -n ci-pipelines (SUCCEEDED True) ; k get deploy -n staging
Diff: solutions/q7-task.yaml, solutions/q7-pipeline-entry.yaml

## 3. Q9 PSS one-liner + patch — timer 2
Reset: k label ns regulated pod-security.kubernetes.io/enforce- pod-security.kubernetes.io/warn- pod-security.kubernetes.io/audit-; k apply -f 01-fixtures.yaml
enforce=baseline, warn=restricted, audit=restricted on regulated; remove privileged from legacy-app.
Verify: k get ns regulated --show-labels ; k rollout status deploy/legacy-app -n regulated
Diff: solutions/q9.sh

## 4. Q13 set env — timer 2
Reset: k set env deploy/checkout-svc -n tracing OTEL_RESOURCE_ATTRIBUTES- OTEL_TRACES_SAMPLER- OTEL_TRACES_SAMPLER_ARG-
resource attrs service.version=2.1,deployment.environment=production; sampler parentbased_traceidratio 0.25.
Verify: k set env deploy/checkout-svc -n tracing --list   (5 vars: 2 old + 3 new)
Diff: solutions/q13.sh

## 5. Q6 LimitRange + quota — timer 4
Reset: k delete limitrange,quota --all -n team-billing
LimitRange team-billing-limits (Container max 1/1Gi, min 50m/64Mi, ratio cpu 4); quota team-billing-quota
(5 Deployments, 3 Services, 4 PVCs, 10Gi requests.storage).
Verify: k describe limitrange,quota -n team-billing
Diff: solutions/q6.yaml

## 6. Q12 Grafana two curls — timer 5
Reset: curl -s -X DELETE -u admin:prom-operator http://localhost:30081/api/datasources/name/prom-main; curl -s -X DELETE -u admin:prom-operator http://localhost:30081/api/dashboards/uid/cluster-health
Line 1 is `k get svc -n monitoring`. Datasource prom-main → that Prometheus svc:9090. Import /root/cluster-health-dashboard.json.
Verify: curl -s -u admin:prom-operator http://localhost:30081/api/datasources | grep -o '"name":"[^"]*"' ;
        curl -s -u admin:prom-operator "http://localhost:30081/api/search?query=Cluster" 
Diff: solutions/q12.sh

## 7. Q14 four commands — timer 3
Reset: rm -f /root/highest-cost-ns.txt; k annotate ns retail-catalog cost-report-; k set resources deploy payments -n retail-checkout --requests=cpu=500m,memory=512Mi
Pretend OpenCost said highest = retail-checkout (payments), lowest = retail-catalog. Write file, right-size requests
200m/256Mi (limits untouched), annotate.
Verify: cat /root/highest-cost-ns.txt ; k get deploy payments -n retail-checkout -o jsonpath='{.spec.template.spec.containers[0].resources}' ; k get ns retail-catalog -o jsonpath='{.metadata.annotations}'
Diff: solutions/q14.sh
