#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/poddisruptionbudget-api-pdb.yaml
# Kubernetes / Cloud-Native Manifest (k8s-poddisruptionbudget-api- | containers-k8s-ops/c079)
apiVersion: policy/v1
LEGACY_DRIFT_C079
metadata:
  name: api-pdb
  namespace: prod
EOF
