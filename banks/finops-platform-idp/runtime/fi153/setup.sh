#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/dns.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-dns-keda | finops-platform-idp/fi153)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI153
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
