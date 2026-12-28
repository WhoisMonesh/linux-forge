#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/meteor.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-m | cicd-gitops-advanced/ci170)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI170
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
