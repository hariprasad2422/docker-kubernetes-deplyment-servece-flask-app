#!/bin/bash

# Start Minikube cluster (creates local Kubernetes cluster)
minikube start

# Connect your terminal to Minikube’s Docker environment
# So any docker build will be inside Minikube (important!)
eval $(minikube docker-env)

# Build Docker image from Dockerfile in current directory
# Image name: system-info-app
docker build -t system-info-app .

# Delete old deployment if it exists (avoid conflicts)
kubectl delete -f deployment.yaml --ignore-not-found

# Delete old service if it exists (avoid port conflicts)
kubectl delete -f service.yaml --ignore-not-found

# Create/Apply new deployment (creates pods)
kubectl apply -f deployment.yaml

# Create/Apply service (exposes app outside cluster)
kubectl apply -f service.yaml

# Check pod status (should be Running)
kubectl get pods

# Open application in browser using Minikube service
minikube service system-info-service

