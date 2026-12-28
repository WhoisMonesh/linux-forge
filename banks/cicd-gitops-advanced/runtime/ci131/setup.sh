#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/beacon.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-b | cicd-gitops-advanced/ci131)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI131
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
