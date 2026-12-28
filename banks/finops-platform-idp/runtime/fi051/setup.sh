#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/idx.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-idx | finops-platform-idp/fi051)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: idx
spec:
  type: service
  owner: team-unassigned
EOF
