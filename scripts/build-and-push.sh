#!/usr/bin/env bash
# Builds Mealie from source (pinned release tag) and pushes it to Docker Hub.
set -euo pipefail
MEALIE_TAG=v3.33.0
IMAGE=amesscalledlena/mealie:v1

git clone --depth 1 --branch "$MEALIE_TAG" https://github.com/mealie-recipes/mealie.git mealie-src
cd mealie-src
docker build -f docker/Dockerfile -t "$IMAGE" .
docker push "$IMAGE"
