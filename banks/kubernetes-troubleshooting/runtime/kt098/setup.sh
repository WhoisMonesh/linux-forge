#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-file.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: file-web
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: file
  template:
    metadata:
      labels:
        app: file
    spec:
      containers:
        - name: nginx
          image: nginx:does-not-exist
          ports:
            - containerPort: 80
EOF
