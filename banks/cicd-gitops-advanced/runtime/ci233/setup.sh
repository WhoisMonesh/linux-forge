#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/node.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-no | cicd-gitops-advanced/ci233)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  LEGACY_DRIFT_CI233
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
