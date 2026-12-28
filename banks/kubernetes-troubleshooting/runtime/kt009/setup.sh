#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-bak.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: bak-deploy
  namespace: prod
  labels:
    app: bak
spec:
  replicas: 2
  selector:
    matchLabels:
      app: bak
  template:
    metadata:
      labels:
        app: bak
    spec:
      containers:
        - name: bak
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
