#!/usr/bin/env bash
mkdir -p /opt/devsec/kyverno
cat <<'EOF' > /opt/devsec/kyverno/dns.yaml
# Kubernetes / Cloud-Native Manifest (kyverno-clusterpolicy-dns-ky | security-compliance-devsecops/se091)
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  insecure_default_cfg
spec:
  validationFailureAction: Enforce
EOF
