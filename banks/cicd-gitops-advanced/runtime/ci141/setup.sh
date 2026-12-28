#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/drift.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-d | cicd-gitops-advanced/ci141)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI141
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
