#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/theta.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-th | cicd-gitops-advanced/ci187)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  LEGACY_DRIFT_CI187
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
