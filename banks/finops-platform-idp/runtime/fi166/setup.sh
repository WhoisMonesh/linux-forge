#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/geo.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-geo-keda | finops-platform-idp/fi166)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI166
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
