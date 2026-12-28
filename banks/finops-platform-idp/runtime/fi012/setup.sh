#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/blob.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-blo | finops-platform-idp/fi012)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: blob
spec:
  type: service
  owner: team-unassigned
EOF
