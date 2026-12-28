#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/mesh.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-mes | finops-platform-idp/fi061)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: mesh
spec:
  type: service
  owner: team-unassigned
EOF
