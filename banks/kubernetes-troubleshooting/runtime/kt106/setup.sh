#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-gql.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gql-web
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: gql
  template:
    metadata:
      labels:
        app: gql
    spec:
      containers:
        - name: nginx
          image: nginx:does-not-exist
          ports:
            - containerPort: 80
EOF
