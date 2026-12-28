#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/form.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-for | finops-platform-idp/fi040)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: form
spec:
  type: service
  owner: team-unassigned
EOF
