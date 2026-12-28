#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-cli.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: cli-deploy
  namespace: prod
  labels:
    app: cli
spec:
  replicas: 2
  selector:
    matchLabels:
      app: cli
  template:
    metadata:
      labels:
        app: cli
    spec:
      containers:
        - name: cli
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
