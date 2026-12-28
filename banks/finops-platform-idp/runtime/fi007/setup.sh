#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/auth.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-aut | finops-platform-idp/fi007)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: auth
spec:
  type: service
  owner: team-unassigned
EOF
