#!/usr/bin/env bash
mkdir -p /opt/helm/harbor-chart
cat <<'EOF' > /opt/helm/harbor-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-harbor-c | containers-k8s-ops/c097)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
