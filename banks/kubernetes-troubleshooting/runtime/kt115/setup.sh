#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-ing.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: ing-web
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
        - name: nginx
          image: nginx:does-not-exist
          ports:
            - containerPort: 80
EOF
