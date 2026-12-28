#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/drift.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-dr | cicd-gitops-advanced/ci201)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  LEGACY_DRIFT_CI201
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
