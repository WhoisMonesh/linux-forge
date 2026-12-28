#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/iam.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-iam | finops-platform-idp/fi050)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: iam
spec:
  type: service
  owner: team-unassigned
EOF
