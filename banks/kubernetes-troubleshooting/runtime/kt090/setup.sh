#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-db.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: db-web
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: db
  template:
    metadata:
      labels:
        app: db
    spec:
      containers:
        - name: nginx
          image: nginx:does-not-exist
          ports:
            - containerPort: 80
EOF
