#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/fw.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-fw- | finops-platform-idp/fi041)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: fw
spec:
  type: service
  owner: team-unassigned
EOF
