#!/usr/bin/env bash
mkdir -p /opt/helm/logging-chart
cat <<'EOF' > /opt/helm/logging-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-logging- | containers-k8s-ops/c087)
apiVersion: v2
deprecated_k8s_val
version: 1.0.0
appVersion: "1.0.0"
EOF
