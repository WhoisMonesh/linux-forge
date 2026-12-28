#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/helix.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-he | cicd-gitops-advanced/ci214)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  LEGACY_DRIFT_CI214
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
