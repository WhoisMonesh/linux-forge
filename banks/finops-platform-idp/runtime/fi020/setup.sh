#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/chat.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-cha | finops-platform-idp/fi020)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: chat
spec:
  type: service
  owner: team-unassigned
EOF
