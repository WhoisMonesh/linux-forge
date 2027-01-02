#!/usr/bin/env bash
mkdir -p /opt/helm/vault-chart
cat <<'EOF' > /opt/helm/vault-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-vault-ch | containers-k8s-ops/c089)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
