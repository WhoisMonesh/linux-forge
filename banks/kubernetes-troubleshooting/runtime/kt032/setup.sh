#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-etl.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: etl-deploy
  namespace: prod
  labels:
    app: etl
spec:
  replicas: 2
  selector:
    matchLabels:
      app: etl
  template:
    metadata:
      labels:
        app: etl
    spec:
      containers:
        - name: etl
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
