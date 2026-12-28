#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/cobalt.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-c | cicd-gitops-advanced/ci137)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI137
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
