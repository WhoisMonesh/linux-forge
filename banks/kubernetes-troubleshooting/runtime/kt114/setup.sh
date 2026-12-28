#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-img.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: img-web
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: img
  template:
    metadata:
      labels:
        app: img
    spec:
      containers:
        - name: nginx
          image: nginx:does-not-exist
          ports:
            - containerPort: 80
EOF
