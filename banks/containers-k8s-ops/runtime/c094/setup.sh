#!/usr/bin/env bash
mkdir -p /opt/helm/minio-chart
cat <<'EOF' > /opt/helm/minio-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-minio-ch | containers-k8s-ops/c094)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
