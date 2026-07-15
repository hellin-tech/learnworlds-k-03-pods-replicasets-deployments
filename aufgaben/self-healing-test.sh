#!/bin/bash
echo "=== Self-Healing Test ==="

echo "--- Schritt 1: Deployment anwenden ---"
# kubectl apply -f api-deployment.yaml

echo ""
echo "--- Schritt 2: Pods prüfen ---"
kubectl get pods -n novatech-dev -l app=api-server
# Wie viele Pods laufen?

echo ""
echo "--- Schritt 3: Pod löschen ---"
# TODO: Lösche einen der Pods
# kubectl delete pod <POD-NAME> -n novatech-dev

echo ""
echo "--- Schritt 4: Sofort erneut prüfen ---"
kubectl get pods -n novatech-dev -l app=api-server
# Was ist passiert? Wie schnell wurde ein neuer Pod erstellt?

echo ""
echo "--- Schritt 5: ReplicaSet anzeigen ---"
kubectl get replicaset -n novatech-dev
# Wie viele Pods zeigt DESIRED vs. CURRENT?

echo ""
echo "=== Fragen ==="
echo "1. Warum wurde der Pod automatisch neu erstellt?"
echo "2. Hat der neue Pod denselben Namen wie der gelöschte?"
echo "3. Was passiert, wenn du replicas auf 5 änderst?"
echo "   kubectl scale deployment api-server --replicas=5 -n novatech-dev"
