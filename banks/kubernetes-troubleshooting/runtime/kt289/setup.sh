#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/sec-fw.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: fw-worker
  namespace: prod
spec:
  replicas: 1
  selector:
    matchLabels:
      app: fw
  template:
    metadata:
      labels:
        app: fw
    spec:
      containers:
        - name: worker
          image: alpine:3.20
          securityContext:
            privileged: true
            allowPrivilegeEscalation: false
            readOnlyRootFilesystem: true
EOF
