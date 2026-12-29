#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/gql.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-gql-ky | security-compliance-devsecops/se106)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
