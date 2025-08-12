---
```make
KNS=shop

apply:
	kubectl apply -f manifests/namespace.yaml
	kubectl apply -f manifests/istio-gw-vs.yaml
	kubectl apply -f manifests/checkout-svc-hpa.yaml
	kubectl apply -f manifests/payments-svc.yaml
	kubectl apply -f manifests/inventory-svc.yaml
	kubectl apply -f manifests/checkout-deploy.yaml
	kubectl apply -f manifests/payments-deploy.yaml
	kubectl apply -f manifests/inventory-deploy.yaml
	kubectl apply -f manifests/prometheus-scrape-istio.yaml
	kubectl apply -f manifests/alert-checkout-5xx.yaml
	kubectl apply -f manifests/loki-promtail.yaml
	kubectl apply -f manifests/tempo-minimal.yaml

traffic:
	kubectl apply -f manifests/traffic-k6-job.yaml

chaos:
	kubectl apply -f manifests/chaos-ghostpod-job.yaml

clean:
	kubectl delete -f manifests --ignore-not-found=true