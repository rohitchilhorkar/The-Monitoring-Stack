# Ghost Pod Lab (Istio + Prometheus)

This lab reproduces a “Ghost Pod”:
- A `checkout` pod gets stuck in **Terminating** due to a bogus finalizer.
- The **app container** is killed; the **istio-proxy** sidecar continues to run.
- Prometheus keeps scraping the proxy metrics; Istio briefly drains traffic → 5xx.
- Dashboards/alerts go red while `kubectl` looks green.

## Prereqs
- Kubernetes (kind/k3d/minikube) with:
  - Istio (sidecar injection enabled, Telemetry v2 default)
  - Prometheus + Alertmanager (or kube-prometheus-stack), Grafana
  - Loki + Tempo
- `kubectl`, `make`, `istioctl`

## Quickstart
```bash
make apply         
make traffic       
make chaos        

gcloud container clusters create monitoring-cluster-3-nodes \
  --zone asia-south1 \
  --num-nodes=3 \
  --disk-type=pd-ssd \
  --disk-size=30GB

gcloud container clusters get-credentials monitoring-cluster-1-node --region asia-south1 --project plated-hash-459110-g8
