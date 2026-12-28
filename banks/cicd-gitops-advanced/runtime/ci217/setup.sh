#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/jade.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-ja | cicd-gitops-advanced/ci217)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  LEGACY_DRIFT_CI217
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
