#!/usr/bin/env bash
set -euo pipefail

ROOT_APPLICATION_URL="${ROOT_APPLICATION_URL:-https://raw.githubusercontent.com/dgkim-lab/kube-hello-gitops/main/argocd/root-application.yaml}"

need() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "Missing required command: $1" >&2
    exit 1
  }
}

need kubectl

echo "Applying GitOps root application:"
echo "${ROOT_APPLICATION_URL}"
kubectl apply -f "${ROOT_APPLICATION_URL}"

echo "Current Argo CD applications:"
kubectl get applications -n argocd
