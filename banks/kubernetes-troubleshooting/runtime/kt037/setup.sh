#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-fin.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: fin-deploy
  namespace: prod
  labels:
    app: fin
spec:
  replicas: 2
  selector:
    matchLabels:
      app: fin
  template:
    metadata:
      labels:
        app: fin
    spec:
      containers:
        - name: fin
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
