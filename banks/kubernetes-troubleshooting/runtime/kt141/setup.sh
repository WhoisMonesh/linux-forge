#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/oom-cart.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: cart-api
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: cart
  template:
    metadata:
      labels:
        app: cart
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
