#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/boot.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-boot-k | security-compliance-devsecops/se075)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE075
spec:
  validationFailureAction: Enforce
EOF
