#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/granite.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-g | cicd-gitops-advanced/ci152)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI152
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
