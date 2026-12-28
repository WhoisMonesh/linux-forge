#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/atlas.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-a | cicd-gitops-advanced/ci130)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI130
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
