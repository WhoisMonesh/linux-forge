#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/cart.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-cart-k | security-compliance-devsecops/se079)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
