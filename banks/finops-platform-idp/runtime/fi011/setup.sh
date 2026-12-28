#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/bill.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-bil | finops-platform-idp/fi011)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: bill
spec:
  type: service
  owner: team-unassigned
EOF
