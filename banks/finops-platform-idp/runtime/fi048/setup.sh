#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/hook.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-hoo | finops-platform-idp/fi048)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: hook
spec:
  type: service
  owner: team-unassigned
EOF
