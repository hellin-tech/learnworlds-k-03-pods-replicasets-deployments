# K-03: Pods, ReplicaSets & Deployments

## NovaTech-Szenario
Tom hat den minikube-Cluster aufgesetzt und einen einzelnen API-Pod gestartet. Beim Testen stoppt er den Node – der Pod ist tot, kein Self-Healing. "Naked Pods" ohne Deployment taugen nicht für Produktion. Tom lernt die Kette Deployment → ReplicaSet → Pod.

## Lernziele
- Pod-Manifeste in YAML schreiben und verstehen
- ReplicaSets und ihre Rolle im Self-Healing verstehen
- Deployments für Rolling Updates und Rollbacks einsetzen
- Resource Requests/Limits und Health-Probes konfigurieren

## Voraussetzungen
- minikube Cluster läuft (K-02)
- kubectl konfiguriert

## Aufgaben

### Aufgabe 1: Pod-Manifest schreiben
Erstelle das Pod-Manifest in `aufgaben/api-pod.yaml`. Ergänze die TODO-Felder.

### Aufgabe 2: Deployment erstellen
Erstelle das Deployment in `aufgaben/api-deployment.yaml` mit 3 Replicas und Health-Probes.

### Aufgabe 3: Self-Healing testen
Arbeite `aufgaben/self-healing-test.sh` durch.

### Aufgabe 4: Rolling Update & Rollback
Arbeite `aufgaben/rolling-update.sh` durch.

## Lösung
Musterlösungen im Ordner `loesung/`.
