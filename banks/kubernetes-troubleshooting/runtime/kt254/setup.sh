#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/sec-arch.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: arch-worker
  namespace: prod
spec:
  replicas: 1
  selector:
    matchLabels:
      app: arch
  template:
    metadata:
      labels:
        app: arch
    spec:
      containers:
        - name: worker
          image: alpine:3.20
          securityContext:
            privileged: true
            allowPrivilegeEscalation: false
            readOnlyRootFilesystem: true
EOF
