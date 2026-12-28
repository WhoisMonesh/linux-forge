#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-ing.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: ing-deploy
  namespace: prod
  labels:
    app: ing
spec:
  replicas: 2
  selector:
    matchLabels:
      app: ing
  template:
    metadata:
      labels:
        app: ing
    spec:
      containers:
        - name: ing
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
