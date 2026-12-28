#!/usr/bin/env bash
mkdir -p /opt/helm/web-chart
cat <<'EOF' > /opt/helm/web-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-web-char | containers-k8s-ops/c082)
apiVersion: v2
LEGACY_DRIFT_C082
version: 1.0.0
appVersion: "1.0.0"
EOF
