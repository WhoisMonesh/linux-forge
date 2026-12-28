#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/helix.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-h | cicd-gitops-advanced/ci154)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI154
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
