#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/oom-ing.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: ing-api
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: ing
  template:
    metadata:
      labels:
        app: ing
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
