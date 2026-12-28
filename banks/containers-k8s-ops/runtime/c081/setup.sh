#!/usr/bin/env bash
mkdir -p /opt/helm/api-chart
cat <<'EOF' > /opt/helm/api-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-api-char | containers-k8s-ops/c081)
apiVersion: v2
LEGACY_DRIFT_C081
version: 1.0.0
appVersion: "1.0.0"
EOF
