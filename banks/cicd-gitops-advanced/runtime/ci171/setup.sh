#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/nexus.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-n | cicd-gitops-advanced/ci171)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI171
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
