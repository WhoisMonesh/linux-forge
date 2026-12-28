#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/matrix.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-m | cicd-gitops-advanced/ci166)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI166
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
