# Next Study Topics

## Kustomize

Study how the GitOps repository uses `base` and `overlays/dev` directories to keep shared Kubernetes manifests separate from environment-specific changes.

Questions to answer:

- What does `kustomization.yaml` include?
- How does an overlay change image, namespace, labels, or replicas?
- When should a new environment get a new overlay?

## External access

The first lab uses `kubectl port-forward`. Next, study production-style ingress options for K3s:

- Service type `LoadBalancer`
- Ingress resources
- K3s Traefik defaults
- TLS certificates
- DNS records

## Image versions

The app repository publishes image tags from GitHub Actions. Study how GitOps should deploy new versions:

- mutable `latest` tag for quick experiments
- immutable SHA tags for repeatable deployments
- manual GitOps commit that changes the image tag
- automated image update tools after the manual flow is understood

## Argo CD operations

Useful areas to study after the first deployment:

- sync status and health status
- auto-sync versus manual sync
- pruning deleted resources
- self-healing drift
- app-of-apps pattern
- repository credentials
- projects and RBAC
