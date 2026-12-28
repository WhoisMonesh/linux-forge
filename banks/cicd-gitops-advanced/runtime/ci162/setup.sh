#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/lattice.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-l | cicd-gitops-advanced/ci162)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI162
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
