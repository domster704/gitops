#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

export KUBECONFIG=/etc/rancher/k3s/k3s.yaml

SSH_KEY="$HOME/.ssh/gitops"

[[ -r "$SSH_KEY" ]] || {
    echo "SSH key not found: $SSH_KEY" >&2
    exit 1
}

helm repo add argo https://argoproj.github.io/argo-helm --force-update
helm repo update argo

helm upgrade --install argocd argo/argo-cd \
    --namespace argocd \
    --create-namespace \
    --version 10.20.4 \
    --values clusters/homelab/infrastructure/gitops/argocd/values.yaml \
    --wait \
    --timeout 10m

kubectl -n argocd create secret generic gitops-repository \
    --from-literal=type=git \
    --from-literal=url=git@github.com:domster704/gitops.git \
    --from-file=sshPrivateKey="$SSH_KEY" \
    --dry-run=client -o yaml | kubectl apply --server-side -f -

kubectl -n argocd label secret gitops-repository \
    argocd.argoproj.io/secret-type=repository \
    --overwrite

kubectl apply -f bootstrap/root-application.yaml

kubectl -n argocd get pods,applications,svc