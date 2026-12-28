#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/acct.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-acc | finops-platform-idp/fi001)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: acct
spec:
  type: service
  owner: team-unassigned
EOF
