# Connect kubectl to K3s

## Install kubectl on Linux

`kubectl` can be installed as a single binary. Put it somewhere on your `PATH`, such as `~/bin`.

Example for Linux amd64:

```shell
cd ~/Downloads
curl -O https://s3.us-west-2.amazonaws.com/amazon-eks/1.35.3/2026-04-08/bin/linux/amd64/kubectl
cp kubectl ~/bin/
chmod +x ~/bin/kubectl
kubectl version
```

Adjust `amd64` to your Linux CPU architecture if needed.

## Configure local kubeconfig

Copy the K3s kubeconfig from the server:

```shell
mkdir -p ~/.kube
scp user@K3S_SERVER_IP:/etc/rancher/k3s/k3s.yaml ~/.kube/k3s.yaml
```

Edit `~/.kube/k3s.yaml` and change the API server address from `127.0.0.1` to the K3s server IP address.

Merge the K3s config into your default kubeconfig:

```shell
KUBECONFIG=~/.kube/config:~/.kube/k3s.yaml kubectl config view --flatten > /tmp/config
mv /tmp/config ~/.kube/config
```

## Verify access

```shell
kubectl version
kubectl config get-contexts
kubectl get pods -A
```

Continue only after `kubectl get pods -A` succeeds against the intended K3s cluster.
