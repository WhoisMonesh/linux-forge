#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/ember.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-e | cicd-gitops-advanced/ci144)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI144
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
