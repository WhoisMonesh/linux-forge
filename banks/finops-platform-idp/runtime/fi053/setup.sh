#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/ing.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-ing | finops-platform-idp/fi053)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: ing
spec:
  type: service
  owner: team-unassigned
EOF
