#!/usr/bin/env bash
mkdir -p /opt/helm/keycloak-chart
cat <<'EOF' > /opt/helm/keycloak-chart/Chart.yaml
# Kubernetes / Cloud-Native Manifest (helm-chart-metadata-keycloak | containers-k8s-ops/c095)
apiVersion: v2
LEGACY_DRIFT_C095
version: 1.0.0
appVersion: "1.0.0"
EOF
