#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/cms.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-cms-keda | finops-platform-idp/fi147)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI147
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
