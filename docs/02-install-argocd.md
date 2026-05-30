# Install Argo CD

## Install server components

Create the `argocd` namespace and install Argo CD:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
```

The helper script runs the same flow and tolerates an existing namespace:

```shell
./scripts/install-argocd.sh
```

## Install CLI on Linux

The `argocd` CLI can be installed as a single Linux binary:

```shell
cd ~/Downloads
wget https://github.com/argoproj/argo-cd/releases/download/v3.4.2/argocd-linux-amd64
cp argocd-linux-amd64 ~/bin/argocd
chmod +x ~/bin/argocd
argocd version --client
```

Adjust `amd64` to your Linux CPU architecture if needed. Check the Argo CD releases page for the newest version before installing on a different date.

## Access the web UI

Use port forwarding for the first local login:

```shell
./scripts/port-forward-argocd.sh
```

Then open:

```text
https://localhost:8080
```

The initial username is `admin`. Get the generated password with:

```shell
argocd admin initial-password -n argocd
```

The browser may warn about the local TLS certificate. That is expected for this first port-forwarded access path.
