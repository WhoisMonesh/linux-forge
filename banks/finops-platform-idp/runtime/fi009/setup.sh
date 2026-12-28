#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/bak.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-bak | finops-platform-idp/fi009)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: bak
spec:
  type: service
  owner: team-unassigned
EOF
