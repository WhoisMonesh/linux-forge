#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/oxide.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-o | cicd-gitops-advanced/ci179)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI179
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
