#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cron.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-cro | finops-platform-idp/fi026)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cron
spec:
  type: service
  owner: team-unassigned
EOF
