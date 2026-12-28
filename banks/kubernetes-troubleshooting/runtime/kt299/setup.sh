#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/sec-idx.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: idx-worker
  namespace: prod
spec:
  replicas: 1
  selector:
    matchLabels:
      app: idx
  template:
    metadata:
      labels:
        app: idx
    spec:
      containers:
        - name: worker
          image: alpine:3.20
          securityContext:
            privileged: true
            allowPrivilegeEscalation: false
            readOnlyRootFilesystem: true
EOF
