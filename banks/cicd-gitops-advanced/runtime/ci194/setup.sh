#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/cedar.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-ce | cicd-gitops-advanced/ci194)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  LEGACY_DRIFT_CI194
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
