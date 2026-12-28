#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/flag.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-fla | finops-platform-idp/fi038)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: flag
spec:
  type: service
  owner: team-unassigned
EOF
