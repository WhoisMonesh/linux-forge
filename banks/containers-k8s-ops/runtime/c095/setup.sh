#!/usr/bin/env bash
mkdir -p /opt/helm/keycloak-chart
cat <<'EOF' > /opt/helm/keycloak-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-keycloak | containers-k8s-ops/c095)
apiVersion: v2
probes_unconfigured
version: 1.0.0
appVersion: "1.0.0"
EOF
