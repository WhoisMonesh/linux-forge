#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/auto.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-aut | finops-platform-idp/fi008)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: auto
spec:
  type: service
  owner: team-unassigned
EOF
