#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-gw.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gw-deploy
  namespace: prod
  labels:
    app: gw
spec:
  replicas: 2
  selector:
    matchLabels:
      app: gw
  template:
    metadata:
      labels:
        app: gw
    spec:
      containers:
        - name: gw
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
