#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cli.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-cli | finops-platform-idp/fi022)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cli
spec:
  type: service
  owner: team-unassigned
EOF
