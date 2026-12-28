#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/fed.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-fed | finops-platform-idp/fi035)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: fed
spec:
  type: service
  owner: team-unassigned
EOF
