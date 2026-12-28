#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/fusion.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-f | cicd-gitops-advanced/ci150)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI150
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
