#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/lantern.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-l | cicd-gitops-advanced/ci161)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  legacy_runner_stage
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
