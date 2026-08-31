# Architecture decisions

## EKS
EKS was selected because the role and assignment focus on cloud-native deployment and it allows the same cluster to host application, GitOps and monitoring workloads.

## Jenkins and Argo CD
Jenkins handles CI work: tests, scans, image build and image push. Argo CD handles deployment from Git. This keeps CI and CD responsibilities separate.

## Staging and production
Staging is automatically synchronized by Argo CD after Jenkins updates the staging image tag. Production requires a Jenkins approval step and uses manual Argo CD synchronization.

## Monitoring
kube-prometheus-stack provides Kubernetes metrics through Prometheus, node-exporter and kube-state-metrics. The application exposes custom Prometheus metrics.
