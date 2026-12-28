#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-file.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: file-deploy
  namespace: prod
  labels:
    app: file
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
        - name: file
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
