#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/gw.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-gw-keda | finops-platform-idp/fi170)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI170
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
