#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/zeta.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-ze | cicd-gitops-advanced/ci186)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  deprecated_ci_target
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
