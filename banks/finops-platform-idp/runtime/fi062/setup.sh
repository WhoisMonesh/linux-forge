#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/meta.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-met | finops-platform-idp/fi062)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: meta
spec:
  type: service
  owner: team-unassigned
EOF
