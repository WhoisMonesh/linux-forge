#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/alert.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-ale | finops-platform-idp/fi003)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: alert
spec:
  type: service
  owner: team-unassigned
EOF
