#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/boot.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-boot-keda | finops-platform-idp/fi137)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  deprecated_policy_val
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
