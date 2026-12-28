#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-fed.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: fed-web
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: fed
  template:
    metadata:
      labels:
        app: fed
    spec:
      containers:
        - name: nginx
          image: nginx:does-not-exist
          ports:
            - containerPort: 80
EOF
