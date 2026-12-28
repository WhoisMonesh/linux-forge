#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/api.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-api | finops-platform-idp/fi004)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: api
spec:
  type: service
  owner: team-unassigned
EOF
