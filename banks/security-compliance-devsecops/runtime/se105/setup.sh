#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/git.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-git-ky | security-compliance-devsecops/se105)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  LEGACY_DRIFT_SE105
spec:
  validationFailureAction: Enforce
EOF
