# Expose Argo CD with Ingress

K3s includes Traefik by default, so Argo CD can be exposed outside the cluster with a Kubernetes `Ingress`.

This lab uses:

```text
argocd.k3s.dgkim.net
```

## DNS prerequisite

The hostname must resolve to the external IP address that reaches the K3s Traefik entrypoint.

Check DNS from your local machine:

```shell
dig +short argocd.k3s.dgkim.net
```

The result should be the public or private IP address you use to reach the K3s cluster from outside.

## Apply the Ingress

The manifests are stored in:

```text
k8s/argocd-server-insecure.yaml
k8s/argocd-ingress.yaml
```

Apply them with:

```shell
./scripts/apply-argocd-ingress.sh
```

Or directly:

```shell
kubectl apply -f k8s/argocd-server-insecure.yaml
kubectl -n argocd rollout restart deployment/argocd-server
kubectl -n argocd rollout status deployment/argocd-server --timeout=180s
kubectl apply -f k8s/argocd-ingress.yaml
```

## Verify

Check the created Ingress:

```shell
kubectl -n argocd get ingress argocd-server
kubectl -n argocd describe ingress argocd-server
```

Open:

```text
http://argocd.k3s.dgkim.net
```

The helper script first configures `argocd-server` with `server.insecure: "true"` and restarts the deployment. This makes Argo CD serve HTTP inside the cluster, then the Ingress routes to the existing `argocd-server` service on port `80`.

## HTTPS

The included manifest exposes HTTP at the Ingress layer.

For browser HTTPS at `https://argocd.k3s.dgkim.net`, keep Argo CD in `server.insecure` mode, add a TLS certificate secret in the `argocd` namespace, and update the Ingress with a `tls` section:

```yaml
tls:
  - hosts:
      - argocd.k3s.dgkim.net
    secretName: argocd-server-tls
```

For a later study step, use cert-manager or another certificate automation tool to create and renew that secret.
