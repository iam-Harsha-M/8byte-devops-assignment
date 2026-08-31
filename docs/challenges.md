# Challenges and resolutions

## Keeping CI and CD separate
Initially it is tempting to let Jenkins deploy directly with kubectl. The final approach uses Jenkins only to update the desired image version in Git. Argo CD performs the cluster synchronization.

## Monitoring application and cluster metrics
Cluster metrics come from kube-prometheus-stack. Application metrics are exposed directly by the Flask application using prometheus-client.

## Managing production changes
The pipeline includes a Jenkins input step before the production GitOps manifest is updated. This provides a simple approval gate for the assignment.
