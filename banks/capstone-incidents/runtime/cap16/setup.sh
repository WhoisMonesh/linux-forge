#!/usr/bin/env bash
mkdir -p /opt/gitops
cat <<'EOF' > /opt/gitops/values.yaml
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
replicaCount: 0
image:
  repository: ghcr.io/corp/api
  tag: staging-latest-mutable
EOF
cat <<'EOF' > /opt/gitops/argocd-app.yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: api-prod
spec:
  source:
    targetRevision: hotfix-stale
EOF
