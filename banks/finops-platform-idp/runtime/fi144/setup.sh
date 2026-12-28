#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/chat.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-chat-keda | finops-platform-idp/fi144)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI144
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
