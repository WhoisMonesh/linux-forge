#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-fw.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: fw-deploy
  namespace: prod
  labels:
    app: fw
spec:
  replicas: 2
  selector:
    matchLabels:
      app: fw
  template:
    metadata:
      labels:
        app: fw
    spec:
      containers:
        - name: fw
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
