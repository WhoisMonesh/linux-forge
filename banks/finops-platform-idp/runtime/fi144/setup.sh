#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/chat.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-chat-keda | finops-platform-idp/fi144)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  cost_center_unassigned
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
