#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-bus.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: bus-deploy
  namespace: prod
  labels:
    app: bus
spec:
  replicas: 2
  selector:
    matchLabels:
      app: bus
  template:
    metadata:
      labels:
        app: bus
    spec:
      containers:
        - name: bus
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
