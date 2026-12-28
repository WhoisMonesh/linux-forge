#!/usr/bin/env bash
mkdir -p /opt/helm/kafka-chart
cat <<'EOF' > /opt/helm/kafka-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-kafka-ch | containers-k8s-ops/c093)
apiVersion: v2
LEGACY_DRIFT_C093
version: 1.0.0
appVersion: "1.0.0"
EOF
