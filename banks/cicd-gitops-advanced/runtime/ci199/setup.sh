#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/core.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-co | cicd-gitops-advanced/ci199)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  LEGACY_DRIFT_CI199
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
