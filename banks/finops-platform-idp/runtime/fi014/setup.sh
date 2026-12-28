#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/bus.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-bus | finops-platform-idp/fi014)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: bus
spec:
  type: service
  owner: team-unassigned
EOF
