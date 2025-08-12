---
```make
KNS=shop

apply:
	kubectl apply -f namespace.yaml
	kubectl apply -f istio-gw-vs.yaml
	kubectl apply -f checkout-svc-hpa.yaml
	kubectl apply -f payments-svc.yaml
	kubectl apply -f inventory-svc.yaml
	kubectl apply -f checkout-deploy.yaml
	kubectl apply -f payments-deploy.yaml
	kubectl apply -f inventory-deploy.yaml
	kubectl apply -f prometheus-scrape-istio.yaml
	kubectl apply -f alert-checkout-5xx.yaml
	kubectl apply -f loki-promtail.yaml
	kubectl apply -f tempo-minimal.yaml

traffic:
	kubectl apply -f traffic-k6-job.yaml

chaos:
	kubectl apply -f chaos-ghostpod-job.yaml

clean:
	kubectl delete -f manifests --ignore-not-found=true
