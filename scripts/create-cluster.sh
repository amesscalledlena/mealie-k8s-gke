#!/usr/bin/env bash
set -euo pipefail
gcloud config set project mealie-k8s
gcloud services enable container.googleapis.com
gcloud container clusters create mealie-cluster \
  --zone europe-west3-a --num-nodes 3 --machine-type e2-medium --disk-size 30
gcloud container clusters get-credentials mealie-cluster --zone europe-west3-a
