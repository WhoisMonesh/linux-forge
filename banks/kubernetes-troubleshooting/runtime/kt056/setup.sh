#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-key.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: key-deploy
  namespace: prod
  labels:
    app: key
spec:
  replicas: 2
  selector:
    matchLabels:
      app: key
  template:
    metadata:
      labels:
        app: key
    spec:
      containers:
        - name: key
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
