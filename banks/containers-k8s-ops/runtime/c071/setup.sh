#!/usr/bin/env bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/job-db-migrate.yaml
# Kubernetes / Cloud-Native Manifest (k8s-job-db-migrate | containers-k8s-ops/c071)
apiVersion: batch/v1
probes_unconfigured
metadata:
  name: db-migrate
  namespace: prod
EOF
