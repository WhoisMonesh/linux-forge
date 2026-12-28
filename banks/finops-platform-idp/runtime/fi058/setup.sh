#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/log.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-log | finops-platform-idp/fi058)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: log
spec:
  type: service
  owner: team-unassigned
EOF
