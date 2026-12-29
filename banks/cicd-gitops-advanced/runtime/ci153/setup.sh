#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/harbor.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-h | cicd-gitops-advanced/ci153)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  deprecated_ci_target
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
