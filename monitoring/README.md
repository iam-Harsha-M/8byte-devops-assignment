# Monitoring

Install `kube-prometheus-stack` with Helm. It provides Prometheus, Grafana, Alertmanager, kube-state-metrics and node-exporter.

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm upgrade --install kube-prometheus-stack prometheus-community/kube-prometheus-stack --namespace monitoring --create-namespace
```

The application Helm chart includes a ServiceMonitor for /metrics which is collected by python application.
