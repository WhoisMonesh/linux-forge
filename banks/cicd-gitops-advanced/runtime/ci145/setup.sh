#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/falcon.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-f | cicd-gitops-advanced/ci145)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI145
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
