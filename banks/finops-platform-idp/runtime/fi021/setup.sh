#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/ci.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-ci- | finops-platform-idp/fi021)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: ci
spec:
  type: service
  owner: team-unassigned
EOF
