#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-inv.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: inv-deploy
  namespace: prod
  labels:
    app: inv
spec:
  replicas: 2
  selector:
    matchLabels:
      app: inv
  template:
    metadata:
      labels:
        app: inv
    spec:
      containers:
        - name: inv
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
