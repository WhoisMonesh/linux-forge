#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/gw.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-gw- | finops-platform-idp/fi046)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: gw
spec:
  type: service
  owner: team-unassigned
EOF
