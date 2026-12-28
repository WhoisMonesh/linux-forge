#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/app.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-app | finops-platform-idp/fi005)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: app
spec:
  type: service
  owner: team-unassigned
EOF
