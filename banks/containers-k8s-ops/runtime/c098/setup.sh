#!/usr/bin/env bash
mkdir -p /opt/helm/runner-chart
cat <<'EOF' > /opt/helm/runner-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-runner-c | containers-k8s-ops/c098)
apiVersion: v2
LEGACY_DRIFT_C098
version: 1.0.0
appVersion: "1.0.0"
EOF
