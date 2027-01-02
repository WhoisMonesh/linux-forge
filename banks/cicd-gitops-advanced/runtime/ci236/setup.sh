#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/onyx.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-on | cicd-gitops-advanced/ci236)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  legacy_runner_stage
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
