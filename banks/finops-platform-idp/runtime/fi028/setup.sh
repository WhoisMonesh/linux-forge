#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/db.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-db- | finops-platform-idp/fi028)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: db
spec:
  type: service
  owner: team-unassigned
EOF
