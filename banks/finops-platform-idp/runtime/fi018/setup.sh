#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cdn.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-cdn | finops-platform-idp/fi018)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cdn
spec:
  type: service
  owner: team-unassigned
EOF
