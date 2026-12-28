#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/oom-evt.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: evt-api
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: evt
  template:
    metadata:
      labels:
        app: evt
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
