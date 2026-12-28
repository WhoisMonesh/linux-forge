#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/mercury.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-m | cicd-gitops-advanced/ci168)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI168
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
