#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/git.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-git | finops-platform-idp/fi043)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: git
spec:
  type: service
  owner: team-unassigned
EOF
