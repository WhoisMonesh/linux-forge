#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/kernel.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-k | cicd-gitops-advanced/ci159)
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
