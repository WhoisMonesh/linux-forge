#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-cert.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: cert-web
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: cert
  template:
    metadata:
      labels:
        app: cert
    spec:
      containers:
        - name: nginx
          image: nginx:does-not-exist
          ports:
            - containerPort: 80
EOF
