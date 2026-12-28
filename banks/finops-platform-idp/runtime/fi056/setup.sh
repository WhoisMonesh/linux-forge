#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/key.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-key | finops-platform-idp/fi056)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: key
spec:
  type: service
  owner: team-unassigned
EOF
