#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/epsilon.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-ep | cicd-gitops-advanced/ci185)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  legacy_runner_stage
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
