#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cert.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-cer | finops-platform-idp/fi019)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cert
spec:
  type: service
  owner: team-unassigned
EOF
