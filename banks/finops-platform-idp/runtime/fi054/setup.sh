#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/inv.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-inv | finops-platform-idp/fi054)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: inv
spec:
  type: service
  owner: team-unassigned
EOF
