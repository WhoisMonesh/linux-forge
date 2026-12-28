#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/arch.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-arc | finops-platform-idp/fi006)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: arch
spec:
  type: service
  owner: team-unassigned
EOF
