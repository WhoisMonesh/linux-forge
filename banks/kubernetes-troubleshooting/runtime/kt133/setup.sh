#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/oom-bak.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: bak-api
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: bak
  template:
    metadata:
      labels:
        app: bak
    spec:
      containers:
        - name: api
          image: nginx:1.27-alpine
          resources:
            requests:
              memory: "128Mi"
              cpu: "100m"
            limits:
              memory: "16Mi"
              cpu: "500m"
EOF
