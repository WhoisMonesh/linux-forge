#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/evt.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-evt | finops-platform-idp/fi033)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: evt
spec:
  type: service
  owner: team-unassigned
EOF
