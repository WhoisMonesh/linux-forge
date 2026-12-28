#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/horizon.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-h | cicd-gitops-advanced/ci155)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI155
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
