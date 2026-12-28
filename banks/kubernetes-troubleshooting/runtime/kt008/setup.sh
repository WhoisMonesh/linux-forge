#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-auto.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: auto-deploy
  namespace: prod
  labels:
    app: auto
spec:
  replicas: 2
  selector:
    matchLabels:
      app: auto
  template:
    metadata:
      labels:
        app: auto
    spec:
      containers:
        - name: auto
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
