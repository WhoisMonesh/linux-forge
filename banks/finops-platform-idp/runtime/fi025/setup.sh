#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/crm.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-crm | finops-platform-idp/fi025)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: crm
spec:
  type: service
  owner: team-unassigned
EOF
