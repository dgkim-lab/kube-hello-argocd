# kube-hello-argocd

Study repository for learning Argo CD on a K3s cluster.

This repo is the lab guide and local tooling layer. The actual GitOps and application examples live in separate repositories:

- GitOps manifests: <https://github.com/dgkim-lab/kube-hello-gitops>
- Sample app: <https://github.com/dgkim-lab/kube-hello-app>

## Learning path

1. Prepare `kubectl` and connect it to the K3s cluster.
2. Install Argo CD into the `argocd` namespace.
3. Access the Argo CD web UI through port forwarding.
4. Configure external Argo CD access through Ingress.
5. Bootstrap the GitOps root application.
6. Deploy and inspect the sample applications.
7. Configure a Kubernetes pull secret for private GHCR images.

## Prerequisites

- A reachable K3s cluster.
- `kubectl` configured for the K3s cluster.
- `argocd` CLI installed locally for password and application inspection commands.
- A GitHub token with package read access if deploying private GHCR images.

## Quick start

Check your cluster connection:

```shell
kubectl version
kubectl config get-contexts
kubectl get pods -A
```

Install Argo CD:

```shell
./scripts/install-argocd.sh
```

Fetch the initial admin password:

```shell
argocd admin initial-password -n argocd
```

Open the Argo CD UI at <https://localhost:8080>:

```shell
./scripts/port-forward-argocd.sh
```

Configure external Argo CD access through K3s Traefik:

```shell
./scripts/apply-argocd-ingress.sh
```

Then open:

```text
http://argocd.k3s.dgkim.net
```

Bootstrap the GitOps root application:

```shell
./scripts/bootstrap-gitops.sh
```

After Argo CD syncs the app, inspect workloads:

```shell
kubectl get applications -n argocd
kubectl get pods -A
```

## Private GHCR image pull

Copy the environment template and fill in local values:

```shell
cp .env.example .env
```

Load the variables and create or update the image pull secret:

```shell
set -a
. ./.env
set +a
./scripts/create-ghcr-pull-secret.sh
```

Do not commit `.env` or GitHub tokens.

## Docs

- [Connect kubectl to K3s](docs/01-kubectl-k3s.md)
- [Install Argo CD](docs/02-install-argocd.md)
- [Expose Argo CD with Ingress](docs/03-expose-argocd-ingress.md)
- [Bootstrap GitOps](docs/04-bootstrap-gitops.md)
- [Private GHCR images](docs/05-private-ghcr-image.md)
- [Next study topics](docs/06-next-study-topics.md)

## Repository model

This repository intentionally does not duplicate the full GitOps or app repositories. It documents the workflow and provides local helper scripts while keeping deployment state in `kube-hello-gitops` and application code in `kube-hello-app`.
