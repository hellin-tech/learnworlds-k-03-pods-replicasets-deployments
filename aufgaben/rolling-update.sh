#!/bin/bash
echo "=== Rolling Update & Rollback ==="

echo "--- Schritt 1: Aktuelles Deployment ---"
kubectl get deployment api-server -n novatech-dev -o wide

echo ""
echo "--- Schritt 2: Rolling Update starten ---"
# Update auf neues Image
kubectl set image deployment/api-server api=nginx:1.26-alpine -n novatech-dev

echo ""
echo "--- Schritt 3: Rollout beobachten ---"
kubectl rollout status deployment/api-server -n novatech-dev
# Beobachte: kubectl get pods -n novatech-dev -w

echo ""
echo "--- Schritt 4: Rollout-History ---"
kubectl rollout history deployment/api-server -n novatech-dev

echo ""
echo "--- Schritt 5: Rollback ---"
# TODO: Führe einen Rollback auf die vorherige Version durch
# kubectl rollout undo deployment/api-server -n novatech-dev

echo ""
echo "--- Schritt 6: Version prüfen ---"
kubectl get deployment api-server -n novatech-dev -o jsonpath='{.spec.template.spec.containers[0].image}'
echo ""
