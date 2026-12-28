#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/batch.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-bat | finops-platform-idp/fi010)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: batch
spec:
  type: service
  owner: team-unassigned
EOF
