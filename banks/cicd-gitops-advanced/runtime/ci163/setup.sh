#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/legacy.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-l | cicd-gitops-advanced/ci163)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI163
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
