#!/usr/bin/env bash
mkdir -p /opt/helm/cron-chart
cat <<'EOF' > /opt/helm/cron-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-cron-cha | containers-k8s-ops/c084)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
