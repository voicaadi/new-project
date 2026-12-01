#!/bin/bash

kubectl delete -f k8s/ingress.yaml --ignore-not-found=true

kubectl delete -f k8s/frontend-service.yaml --ignore-not-found=true
kubectl delete -f k8s/frontend-deployment.yaml --ignore-not-found=true

kubectl delete -f k8s/backend-service.yaml --ignore-not-found=true
kubectl delete -f k8s/backend-deployment.yaml --ignore-not-found=true

kubectl delete -f k8s/postgres-service.yaml --ignore-not-found=true
kubectl delete -f k8s/postgres-deployment.yaml --ignore-not-found=true

kubectl delete -f k8s/backend-configmap.yaml --ignore-not-found=true

kubectl delete -f k8s/postgres-pv.yaml --ignore-not-found=true

kubectl delete -f k8s/postgres-secret.yaml --ignore-not-found=true