curl -s -X POST http://localhost:30081/api/datasources -u admin:prom-operator -H 'Content-Type: application/json' \
  -d '{"name":"prometheus-metrics","type":"prometheus","url":"http://kube-prometheus-stack-prometheus.monitoring:9090","access":"proxy"}'
curl -s -X POST http://localhost:30081/api/dashboards/db -u admin:prom-operator -H 'Content-Type: application/json' -d '{
  "dashboard": {"title": "Pod Metrics", "panels": [{"type": "gauge", "title": "Total Running Pods",
     "targets": [{"expr": "sum(kube_pod_info)", "datasource": "prometheus-metrics"}],
     "gridPos": {"x": 0, "y": 0, "w": 12, "h": 8}}]}, "overwrite": true}'
# UI alternative is equally valid: Connections -> Data sources -> Add Prometheus ; Dashboards -> New -> Add visualization -> Gauge.
