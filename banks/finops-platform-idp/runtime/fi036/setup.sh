#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/file.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-fil | finops-platform-idp/fi036)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: file
spec:
  type: service
  owner: team-unassigned
EOF
