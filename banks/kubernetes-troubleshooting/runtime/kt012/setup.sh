#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-blob.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: blob-deploy
  namespace: prod
  labels:
    app: blob
spec:
  replicas: 2
  selector:
    matchLabels:
      app: blob
  template:
    metadata:
      labels:
        app: blob
    spec:
      containers:
        - name: blob
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
