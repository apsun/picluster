#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

# nuke all resources
kubectl delete ns testns --ignore-not-found

# stop registry on host
docker inspect registry && docker stop registry

# clean containers and images
docker system prune -af --volumes
