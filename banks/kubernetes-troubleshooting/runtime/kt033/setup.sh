#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-evt.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: evt-deploy
  namespace: prod
  labels:
    app: evt
spec:
  replicas: 2
  selector:
    matchLabels:
      app: evt
  template:
    metadata:
      labels:
        app: evt
    spec:
      containers:
        - name: evt
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
