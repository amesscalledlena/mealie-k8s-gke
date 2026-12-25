# mealie-k8s-gke
## Progress
- [x] Phase 1: Built Mealie `v3.33.0` from source with `docker build` and pushed it to Docker Hub as `amesscalledlena/mealie:v1` (see `scripts/build-and-push.sh`)
- [x] Phase 2: GKE cluster (3 x e2-medium, europe-west3-a), see `scripts/create-cluster.sh`
- [x] Phase 3: Traefik (Helm, 2 replicas, LoadBalancer), see `k8s/traefik/values.yaml`
- [x] Phase 3: Traefik (Helm, 2 replicas, LoadBalancer with reserved static IP), see `k8s/traefik/values.yaml`
- [x] Phase 4: DNS for lenaops.dev, see `docs/dns.md`
- [x] Phase 5: cert-manager + Let's Encrypt ClusterIssuer (HTTP-01 via Traefik), see `k8s/cert-manager/`
- [x] Phase 6: PostgreSQL (StatefulSet + 5Gi PVC) and Adminer at https://dbadmin.lenaops.dev, see `k8s/mealie/`
