#!/usr/bin/env bash
mkdir -p /opt/helm/cert-chart
cat <<'EOF' > /opt/helm/cert-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-cert-cha | containers-k8s-ops/c090)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
