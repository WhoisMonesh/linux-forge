#!/usr/bin/env bash
mkdir -p /opt/helm/redis-chart
cat <<'EOF' > /opt/helm/redis-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-redis-ch | containers-k8s-ops/c091)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
