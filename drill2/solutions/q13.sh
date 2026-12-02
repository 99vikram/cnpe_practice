kubectl set env deployment/checkout-svc -n tracing \
  OTEL_RESOURCE_ATTRIBUTES=service.version=2.1,deployment.environment=production \
  OTEL_TRACES_SAMPLER=parentbased_traceidratio \
  OTEL_TRACES_SAMPLER_ARG=0.25
kubectl set env deployment/checkout-svc -n tracing --list
