#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/cronjob-nightly-bkp.yaml
# Kubernetes / Cloud-Native Manifest (k8s-cronjob-nightly-bkp | containers-k8s-ops/c072)
apiVersion: batch/v1
LEGACY_DRIFT_C072
metadata:
  name: nightly-bkp
  namespace: prod
EOF
