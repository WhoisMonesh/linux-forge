#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/git.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-git-keda | finops-platform-idp/fi167)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI167
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
