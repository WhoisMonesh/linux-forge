#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/gql.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-gql | finops-platform-idp/fi044)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: gql
spec:
  type: service
  owner: team-unassigned
EOF
