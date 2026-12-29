#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/arch.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-arch-keda | finops-platform-idp/fi130)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  deprecated_policy_val
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
