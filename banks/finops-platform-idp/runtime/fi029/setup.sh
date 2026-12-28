#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/dns.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-dns | finops-platform-idp/fi029)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: dns
spec:
  type: service
  owner: team-unassigned
EOF
