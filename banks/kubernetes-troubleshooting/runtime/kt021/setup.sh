#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-ci.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: ci-deploy
  namespace: prod
  labels:
    app: ci
spec:
  replicas: 2
  selector:
    matchLabels:
      app: ci
  template:
    metadata:
      labels:
        app: ci
    spec:
      containers:
        - name: ci
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
