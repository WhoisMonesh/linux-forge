#!/usr/bin/env bash
mkdir -p /opt/helm/canary-chart
cat <<'EOF' > /opt/helm/canary-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-canary-c | containers-k8s-ops/c099)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
