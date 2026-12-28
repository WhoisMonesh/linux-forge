#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/nimbus.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-n | cicd-gitops-advanced/ci172)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI172
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
