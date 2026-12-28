#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-meta.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: meta-deploy
  namespace: prod
  labels:
    app: meta
spec:
  replicas: 2
  selector:
    matchLabels:
      app: meta
  template:
    metadata:
      labels:
        app: meta
    spec:
      containers:
        - name: meta
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
