#!/usr/bin/env bash
mkdir -p /opt/helm/postgres-chart
cat <<'EOF' > /opt/helm/postgres-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-postgres | containers-k8s-ops/c092)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
