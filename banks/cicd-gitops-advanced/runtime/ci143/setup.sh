#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/edge.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-e | cicd-gitops-advanced/ci143)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI143
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
