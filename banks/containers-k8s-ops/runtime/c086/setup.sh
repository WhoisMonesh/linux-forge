#!/usr/bin/env bash
mkdir -p /opt/helm/monitoring-chart
cat <<'EOF' > /opt/helm/monitoring-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-monitori | containers-k8s-ops/c086)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
