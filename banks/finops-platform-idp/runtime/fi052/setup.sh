#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/img.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-img | finops-platform-idp/fi052)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: img
spec:
  type: service
  owner: team-unassigned
EOF
