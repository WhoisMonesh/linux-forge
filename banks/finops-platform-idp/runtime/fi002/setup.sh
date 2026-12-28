#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/adm.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-adm | finops-platform-idp/fi002)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: adm
spec:
  type: service
  owner: team-unassigned
EOF
