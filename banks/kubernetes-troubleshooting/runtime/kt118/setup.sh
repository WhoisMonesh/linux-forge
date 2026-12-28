#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-key.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: key-web
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: key
  template:
    metadata:
      labels:
        app: key
    spec:
      containers:
        - name: nginx
          image: nginx:does-not-exist
          ports:
            - containerPort: 80
EOF
