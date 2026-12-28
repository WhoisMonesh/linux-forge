#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-arch.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: arch-deploy
  namespace: prod
  labels:
    app: arch
spec:
  replicas: 2
  selector:
    matchLabels:
      app: arch
  template:
    metadata:
      labels:
        app: arch
    spec:
      containers:
        - name: arch
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
