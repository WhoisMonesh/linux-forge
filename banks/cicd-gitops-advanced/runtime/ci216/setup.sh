#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/iron.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-ir | cicd-gitops-advanced/ci216)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  LEGACY_DRIFT_CI216
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
