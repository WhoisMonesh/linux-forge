#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-hook.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: hook-deploy
  namespace: prod
  labels:
    app: hook
spec:
  replicas: 2
  selector:
    matchLabels:
      app: hook
  template:
    metadata:
      labels:
        app: hook
    spec:
      containers:
        - name: hook
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
