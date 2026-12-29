#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/flare.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-f | cicd-gitops-advanced/ci147)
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
