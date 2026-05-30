# Private GHCR Images

The sample application repository publishes a Docker image to GitHub Container Registry:

<https://github.com/dgkim-lab/kube-hello-app>

If the image is private, Kubernetes needs an image pull secret in the namespace where the workload runs. Do not commit registry credentials to Git.

## Configure local environment

Copy the example file:

```shell
cp .env.example .env
```

Set values in `.env`:

```shell
NAMESPACE=hello-dev
SECRET_NAME=ghcr-pull-secret
DOCKER_SERVER=ghcr.io
GITHUB_USERNAME=your-github-user
GITHUB_TOKEN=your-token
```

`GITHUB_TOKEN` should have permission to read the private package.

## Create or update the secret

```shell
set -a
. ./.env
set +a
./scripts/create-ghcr-pull-secret.sh
```

The script runs this Kubernetes pattern:

```shell
kubectl -n "${NAMESPACE}" create secret docker-registry "${SECRET_NAME}" \
  --docker-server="${DOCKER_SERVER}" \
  --docker-username="${GITHUB_USERNAME}" \
  --docker-password="${GITHUB_TOKEN}" \
  --dry-run=client -o yaml | kubectl apply -f -
```

The GitOps workload should reference the same pull secret through its pod spec or service account.
