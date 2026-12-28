#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/lattice.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-la | cicd-gitops-advanced/ci222)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  LEGACY_DRIFT_CI222
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
