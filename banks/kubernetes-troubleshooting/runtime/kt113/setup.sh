#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-idx.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: idx-web
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: idx
  template:
    metadata:
      labels:
        app: idx
    spec:
      containers:
        - name: nginx
          image: nginx:does-not-exist
          ports:
            - containerPort: 80
EOF
