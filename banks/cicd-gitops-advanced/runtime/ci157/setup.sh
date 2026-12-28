#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/jade.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-j | cicd-gitops-advanced/ci157)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI157
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
