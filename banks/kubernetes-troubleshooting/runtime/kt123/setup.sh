#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-mesh.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: mesh-web
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: mesh
  template:
    metadata:
      labels:
        app: mesh
    spec:
      containers:
        - name: nginx
          image: nginx:does-not-exist
          ports:
            - containerPort: 80
EOF
