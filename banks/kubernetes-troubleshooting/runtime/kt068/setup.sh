#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-arch.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: arch-web
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: arch
  template:
    metadata:
      labels:
        app: arch
    spec:
      containers:
        - name: nginx
          image: nginx:does-not-exist
          ports:
            - containerPort: 80
EOF
