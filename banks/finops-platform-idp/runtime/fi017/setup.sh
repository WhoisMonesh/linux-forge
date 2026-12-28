#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cart.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-car | finops-platform-idp/fi017)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cart
spec:
  type: service
  owner: team-unassigned
EOF
