#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/kernel.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-ke | cicd-gitops-advanced/ci219)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  deprecated_ci_target
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
