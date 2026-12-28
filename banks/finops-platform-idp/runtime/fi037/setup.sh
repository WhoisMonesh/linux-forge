#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/fin.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-fin | finops-platform-idp/fi037)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: fin
spec:
  type: service
  owner: team-unassigned
EOF
