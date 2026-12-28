#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/glide.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-g | cicd-gitops-advanced/ci151)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI151
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
