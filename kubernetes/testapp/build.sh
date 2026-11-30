#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

# start a local docker registry if one does not already exist
docker inspect registry || docker run -d -p 5000:5000 --name registry registry:latest
[ "$(docker inspect -f '{{.State.Status}}' registry)" == "running" ] || docker start registry

# build localhost:5000/testapp for arm64 and push to local registry
docker buildx build --platform linux/arm64 -t localhost:5000/testapp . --push

# yeet that shit into prod
kubectl apply --prune --all -f resources.yaml
kubectl rollout restart -n testns deployment/testapp-deployment
