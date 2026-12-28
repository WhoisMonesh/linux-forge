#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-idx.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: idx-deploy
  namespace: prod
  labels:
    app: idx
spec:
  replicas: 2
  selector:
    matchLabels:
      app: idx
  template:
    metadata:
      labels:
        app: idx
    spec:
      containers:
        - name: idx
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
