#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/lantern.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-l | cicd-gitops-advanced/ci161)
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
