#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/docs.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-doc | finops-platform-idp/fi030)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: docs
spec:
  type: service
  owner: team-unassigned
EOF
