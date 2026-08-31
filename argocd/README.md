# Argo CD

Install Argo CD:

```bash
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

Update `repoURL` in both Application manifests and apply them:

```bash
kubectl apply -f staging-application.yaml
kubectl apply -f production-application.yaml
```

Staging uses automatic sync. Production is intentionally left as manual sync so production changes are controlled.
