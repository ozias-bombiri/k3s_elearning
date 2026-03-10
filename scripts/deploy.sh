#!/bin/bash
set -e

echo "Déploiement du namespace..."
kubectl apply -f k8s/namespace.yaml

echo "Déploiement du stockage NFS..."
kubectl apply -f k8s/storage/nfs-storage.yaml

echo "Déploiement des secrets MariaDB..."
kubectl apply -f k8s/database/mariadb-secret.yaml

echo "Déploiement MariaDB StatefulSet..."
kubectl apply -f k8s/database/mariadb-statefulset.yaml

echo "Déploiement ConfigMap Moodle..."
kubectl apply -f k8s/moodle/moodle-configmap.yaml

echo "Déploiement Moodle..."
kubectl apply -f k8s/moodle/moodle-deployment.yaml

echo "Déploiement Service Moodle..."
kubectl apply -f k8s/moodle/moodle-service.yaml

echo "Déploiement Ingress Moodle..."
kubectl apply -f k8s/ingress/moodle-ingress.yaml

echo "Déploiement terminé !"
kubectl get all -n moodle