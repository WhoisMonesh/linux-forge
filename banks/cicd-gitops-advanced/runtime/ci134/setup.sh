#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/cedar.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-c | cicd-gitops-advanced/ci134)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI134
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
