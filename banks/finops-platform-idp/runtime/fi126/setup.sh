#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/adm.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-adm-keda | finops-platform-idp/fi126)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI126
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
