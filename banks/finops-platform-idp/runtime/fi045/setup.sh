#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/grpc.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-grp | finops-platform-idp/fi045)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: grpc
spec:
  type: service
  owner: team-unassigned
EOF
