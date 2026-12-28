#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/exp.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-exp | finops-platform-idp/fi034)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: exp
spec:
  type: service
  owner: team-unassigned
EOF
