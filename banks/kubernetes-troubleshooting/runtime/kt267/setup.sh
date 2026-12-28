#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/sec-cert.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: cert-worker
  namespace: prod
spec:
  replicas: 1
  selector:
    matchLabels:
      app: cert
  template:
    metadata:
      labels:
        app: cert
    spec:
      containers:
        - name: worker
          image: alpine:3.20
          securityContext:
            privileged: true
            allowPrivilegeEscalation: false
            readOnlyRootFilesystem: true
EOF
