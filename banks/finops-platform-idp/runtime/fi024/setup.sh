#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/core.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-cor | finops-platform-idp/fi024)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: core
spec:
  type: service
  owner: team-unassigned
EOF
