#!/usr/bin/env bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/job.yaml
# Kubernetes / Cloud-Native Manifest (backstage-component-yaml-job | finops-platform-idp/fi055)
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: job
spec:
  type: service
  owner: team-unassigned
EOF
