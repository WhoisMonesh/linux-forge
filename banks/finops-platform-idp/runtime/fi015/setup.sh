#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cache.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-cac | finops-platform-idp/fi015)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cache
spec:
  type: service
  owner: team-unassigned
EOF
