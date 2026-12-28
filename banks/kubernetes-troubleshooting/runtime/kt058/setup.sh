#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-log.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: log-deploy
  namespace: prod
  labels:
    app: log
spec:
  replicas: 2
  selector:
    matchLabels:
      app: log
  template:
    metadata:
      labels:
        app: log
    spec:
      containers:
        - name: log
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
