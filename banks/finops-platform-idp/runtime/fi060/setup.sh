#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/map.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-map | finops-platform-idp/fi060)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: map
spec:
  type: service
  owner: team-unassigned
EOF
