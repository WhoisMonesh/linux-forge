#!/usr/bin/env bash
mkdir -p /opt/helm/tracing-chart
cat <<'EOF' > /opt/helm/tracing-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-tracing- | containers-k8s-ops/c088)
apiVersion: v2
deprecated_k8s_val
version: 1.0.0
appVersion: "1.0.0"
EOF
