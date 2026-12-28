#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/crm.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-crm-keda | finops-platform-idp/fi149)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI149
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
