#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/sec-img.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: img-worker
  namespace: prod
spec:
  replicas: 1
  selector:
    matchLabels:
      app: img
  template:
    metadata:
      labels:
        app: img
    spec:
      containers:
        - name: worker
          image: alpine:3.20
          securityContext:
            privileged: true
            allowPrivilegeEscalation: false
            readOnlyRootFilesystem: true
EOF
