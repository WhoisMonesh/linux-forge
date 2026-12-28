#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/mail.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-mail-keda | finops-platform-idp/fi183)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI183
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
