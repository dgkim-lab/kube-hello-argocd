#!/usr/bin/env bash
set -euo pipefail

INGRESS_FILE="${ARGOCD_INGRESS_FILE:-k8s/argocd-ingress.yaml}"
CMD_PARAMS_FILE="${ARGOCD_CMD_PARAMS_FILE:-k8s/argocd-server-insecure.yaml}"

need() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "Missing required command: $1" >&2
    exit 1
  }
}

need kubectl

if [[ ! -f "${INGRESS_FILE}" ]]; then
  echo "Ingress file not found: ${INGRESS_FILE}" >&2
  exit 1
fi

if [[ ! -f "${CMD_PARAMS_FILE}" ]]; then
  echo "Argo CD command params file not found: ${CMD_PARAMS_FILE}" >&2
  exit 1
fi

echo "Configuring Argo CD server for HTTP behind Ingress from ${CMD_PARAMS_FILE}."
kubectl apply -f "${CMD_PARAMS_FILE}"

echo "Restarting argocd-server so command parameters take effect."
kubectl -n argocd rollout restart deployment/argocd-server
kubectl -n argocd rollout status deployment/argocd-server --timeout=180s

echo "Applying Argo CD Ingress from ${INGRESS_FILE}."
kubectl apply -f "${INGRESS_FILE}"

echo "Current Argo CD Ingress:"
kubectl -n argocd get ingress argocd-server
