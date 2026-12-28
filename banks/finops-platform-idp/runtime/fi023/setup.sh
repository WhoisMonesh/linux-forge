#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cms.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-cms | finops-platform-idp/fi023)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cms
spec:
  type: service
  owner: team-unassigned
EOF
