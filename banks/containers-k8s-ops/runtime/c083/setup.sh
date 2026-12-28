#!/usr/bin/env bash
mkdir -p /opt/helm/worker-chart
cat <<'EOF' > /opt/helm/worker-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-worker-c | containers-k8s-ops/c083)
apiVersion: v2
LEGACY_DRIFT_C083
version: 1.0.0
appVersion: "1.0.0"
EOF
