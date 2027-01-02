#!/usr/bin/env bash
mkdir -p /opt/helm/ingress-chart
cat <<'EOF' > /opt/helm/ingress-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-ingress- | containers-k8s-ops/c085)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
