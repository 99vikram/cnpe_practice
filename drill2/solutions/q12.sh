kubectl get svc -n monitoring            # -> kube-prometheus-stack-prometheus 9090
curl -s -X POST http://localhost:30081/api/datasources -u admin:prom-operator -H 'Content-Type: application/json' \
  -d '{"name":"prom-main","type":"prometheus","url":"http://kube-prometheus-stack-prometheus.monitoring:9090","access":"proxy"}'
curl -s -X POST http://localhost:30081/api/dashboards/db -u admin:prom-operator -H 'Content-Type: application/json' \
  -d "{\"dashboard\": $(cat /root/cluster-health-dashboard.json), \"overwrite\": true}"
