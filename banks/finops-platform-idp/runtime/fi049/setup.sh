#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/hr.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-hr- | finops-platform-idp/fi049)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: hr
spec:
  type: service
  owner: team-unassigned
EOF
