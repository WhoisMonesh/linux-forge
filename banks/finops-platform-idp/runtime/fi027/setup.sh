#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/data.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-dat | finops-platform-idp/fi027)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: data
spec:
  type: service
  owner: team-unassigned
EOF
