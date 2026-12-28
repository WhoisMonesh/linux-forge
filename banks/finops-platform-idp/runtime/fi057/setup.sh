#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/kiosk.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-kio | finops-platform-idp/fi057)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: kiosk
spec:
  type: service
  owner: team-unassigned
EOF
