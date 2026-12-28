#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-alert.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: alert-deploy
  namespace: prod
  labels:
    app: alert
spec:
  replicas: 2
  selector:
    matchLabels:
      app: alert
  template:
    metadata:
      labels:
        app: alert
    spec:
      containers:
        - name: alert
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
