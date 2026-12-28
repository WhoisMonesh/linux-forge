#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-img.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: img-deploy
  namespace: prod
  labels:
    app: img
spec:
  replicas: 2
  selector:
    matchLabels:
      app: img
  template:
    metadata:
      labels:
        app: img
    spec:
      containers:
        - name: img
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
