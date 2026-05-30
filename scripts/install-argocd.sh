#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${ARGOCD_NAMESPACE:-argocd}"
MANIFEST_URL="${ARGOCD_INSTALL_MANIFEST_URL:-https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml}"

need() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "Missing required command: $1" >&2
    exit 1
  }
}

need kubectl

echo "Using namespace: ${NAMESPACE}"
kubectl create namespace "${NAMESPACE}" --dry-run=client -o yaml | kubectl apply -f -

echo "Installing Argo CD from: ${MANIFEST_URL}"
kubectl apply -n "${NAMESPACE}" --server-side --force-conflicts -f "${MANIFEST_URL}"

echo "Waiting for Argo CD server deployment..."
kubectl -n "${NAMESPACE}" rollout status deployment/argocd-server --timeout=180s

echo "Argo CD installation command completed."
