#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/alpha.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-al | cicd-gitops-advanced/ci181)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  legacy_runner_stage
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
