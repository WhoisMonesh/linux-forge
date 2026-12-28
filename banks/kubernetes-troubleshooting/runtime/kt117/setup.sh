#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-job.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: job-web
  namespace: prod
spec:
  replicas: 2
  selector:
    matchLabels:
      app: job
  template:
    metadata:
      labels:
        app: job
    spec:
      containers:
        - name: nginx
          image: nginx:does-not-exist
          ports:
            - containerPort: 80
EOF
