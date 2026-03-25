#!/bin/bash

# 1. Build Docker Image
docker build -t your-dockerhub-username/system-info-app .

# 2. Push Image to Docker Hub
docker push your-dockerhub-username/system-info-app

# 3. Start Kubernetes (Minikube)
minikube start

# 4. Deploy Application
kubectl apply -f deployment.yaml

# 5. Expose Service
kubectl apply -f service.yaml

# 6. Check Pods
kubectl get pods

# 7. Access Application
minikube service system-info-service
