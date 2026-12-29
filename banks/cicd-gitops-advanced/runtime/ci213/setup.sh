#!/usr/bin/env bash
mkdir -p /opt/gitops/flux
cat <<'EOF' > /opt/gitops/flux/harbor.yaml
# Kubernetes / Cloud-Native Manifest (flux-kustomization-cr-for-ha | cicd-gitops-advanced/ci213)
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  deprecated_ci_target
  namespace: flux-system
spec:
  interval: 5m
  prune: true
EOF
