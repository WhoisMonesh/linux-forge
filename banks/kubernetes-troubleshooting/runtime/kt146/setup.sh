#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/oom-cli.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: cli-api
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: cli
  template:
    metadata:
      labels:
        app: cli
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
