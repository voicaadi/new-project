#!/bin/bash
set -euo pipefail

# Create secrets separately before running this script:
# kubectl create secret generic postgres-secret \
#   --from-literal=POSTGRES_USER=webapp_user \
#   --from-literal=POSTGRES_PASSWORD='YOUR_PASSWORD' \
#   --from-literal=POSTGRES_DB=webapp_db \
#   --dry-run=client -o yaml | kubectl apply -f -

kubectl get secret postgres-secret >/dev/null

kubectl apply -f k8s/postgres-pv.yaml
kubectl apply -f k8s/backend-configmap.yaml
kubectl apply -f k8s/postgres-deployment.yaml
kubectl apply -f k8s/postgres-service.yaml
kubectl apply -f k8s/backend-service.yaml
kubectl apply -f k8s/frontend-service.yaml
kubectl apply -f k8s/ingress.yaml
kubectl apply -f k8s/backend-deployment.yaml
kubectl apply -f k8s/frontend-deployment.yaml

kubectl rollout status deployment/postgres-deployment --timeout=180s
kubectl rollout status deployment/backend-deployment --timeout=180s
kubectl rollout status deployment/frontend-deployment --timeout=180s

echo "Deployment completed."
