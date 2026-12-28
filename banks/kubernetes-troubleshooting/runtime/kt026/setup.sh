#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-cron.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: cron-deploy
  namespace: prod
  labels:
    app: cron
spec:
  replicas: 2
  selector:
    matchLabels:
      app: cron
  template:
    metadata:
      labels:
        app: cron
    spec:
      containers:
        - name: cron
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
