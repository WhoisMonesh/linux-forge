#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/acct.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-acct-keda | finops-platform-idp/fi125)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  cost_center_unassigned
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
