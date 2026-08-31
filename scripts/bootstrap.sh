#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME=${1:-8byte-dev-eks}
REGION=${2:-ap-south-1}

aws eks update-kubeconfig --name "$CLUSTER_NAME" --region "$REGION"

kubectl create namespace argocd --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm upgrade --install monitoring prometheus-community/kube-prometheus-stack --namespace monitoring --create-namespace
