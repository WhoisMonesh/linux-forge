#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/etl.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-etl | finops-platform-idp/fi032)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: etl
spec:
  type: service
  owner: team-unassigned
EOF
