#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/ember.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-em | cicd-gitops-advanced/ci204)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  LEGACY_DRIFT_CI204
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
