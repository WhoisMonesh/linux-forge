#!/usr/bin/env bash
mkdir -p /opt/helm/logging-chart
cat <<'EOF' > /opt/helm/logging-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-logging- | containers-k8s-ops/c087)
apiVersion: v2
LEGACY_DRIFT_C087
version: 1.0.0
appVersion: "1.0.0"
EOF
