#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/edge.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-edg | finops-platform-idp/fi031)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: edge
spec:
  type: service
  owner: team-unassigned
EOF
