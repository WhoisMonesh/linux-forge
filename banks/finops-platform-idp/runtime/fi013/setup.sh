#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/boot.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-boo | finops-platform-idp/fi013)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: boot
spec:
  type: service
  owner: team-unassigned
EOF
