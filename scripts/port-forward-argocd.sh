#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${ARGOCD_NAMESPACE:-argocd}"
LOCAL_PORT="${ARGOCD_LOCAL_PORT:-8080}"
REMOTE_PORT="${ARGOCD_REMOTE_PORT:-443}"

need() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "Missing required command: $1" >&2
    exit 1
  }
}

need kubectl

echo "Forwarding https://localhost:${LOCAL_PORT} to svc/argocd-server in namespace ${NAMESPACE}."
echo "Press Ctrl-C to stop."
kubectl -n "${NAMESPACE}" port-forward svc/argocd-server "${LOCAL_PORT}:${REMOTE_PORT}"
