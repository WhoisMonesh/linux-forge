#!/usr/bin/env bash
mkdir -p /opt/helm/gateway-chart
cat <<'EOF' > /opt/helm/gateway-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-gateway- | containers-k8s-ops/c100)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
