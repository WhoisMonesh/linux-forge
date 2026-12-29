#!/usr/bin/env bash
mkdir -p /opt/helm/api-chart
cat <<'EOF' > /opt/helm/api-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-api-char | containers-k8s-ops/c081)
apiVersion: v2
deprecated_k8s_val
version: 1.0.0
appVersion: "1.0.0"
EOF
