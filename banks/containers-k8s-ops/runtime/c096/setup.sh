#!/usr/bin/env bash
mkdir -p /opt/helm/argocd-chart
cat <<'EOF' > /opt/helm/argocd-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-argocd-c | containers-k8s-ops/c096)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
