echo retail-checkout > /root/highest-cost-ns.txt
kubectl set resources deployment payments -n retail-checkout --requests=cpu=200m,memory=256Mi
kubectl annotate namespace retail-catalog cost-report=reviewed
# (mock 2 variant) kubectl scale deployment frontend -n cost-team-web --replicas=1 ; kubectl label namespace cost-team-data cost-tier=economy
