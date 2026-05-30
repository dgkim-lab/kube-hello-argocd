# Bootstrap GitOps

The GitOps repository defines deployment state for the cluster:

<https://github.com/dgkim-lab/kube-hello-gitops>

Expected structure:

```text
kube-hello-gitops/
|-- argocd/
|   `-- root-application.yaml
|-- apps/
|   `-- dev/
|       |-- hello-app.yaml
|       `-- kube-hello-app.yaml
|-- workloads/
|   |-- hello-app/
|   `-- kube-hello-app/
`-- scripts/
```

## Bootstrap root application

Registering a repository in Argo CD settings does not automatically deploy applications. For the first deployment, apply the root application manifest with `kubectl`:

```shell
kubectl apply -f https://raw.githubusercontent.com/dgkim-lab/kube-hello-gitops/main/argocd/root-application.yaml
```

Or use the helper script:

```shell
./scripts/bootstrap-gitops.sh
```

## Inspect sync

```shell
kubectl get applications -n argocd
kubectl get pods -A
```

You can also inspect the result from the Argo CD web UI.

## Access the hello app

If the sample service is deployed into `hello-dev`, use local port forwarding:

```shell
kubectl -n hello-dev port-forward svc/hello-app 8081:80
```

Then open:

```text
http://localhost:8081
```
