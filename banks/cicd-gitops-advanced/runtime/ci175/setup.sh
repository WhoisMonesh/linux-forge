#!/usr/bin/env bash
mkdir -p /opt/gitops/argocd
cat <<'EOF' > /opt/gitops/argocd/oasis.yaml
# Kubernetes / Cloud-Native Manifest (argo-cd-application-cr-for-o | cicd-gitops-advanced/ci175)
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  LEGACY_DRIFT_CI175
  namespace: argocd
spec:
  syncPolicy:
    automated:
      prune: true
EOF
