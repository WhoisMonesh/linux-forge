#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/meadow.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-m | cicd-gitops-advanced/ci167)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI167
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
