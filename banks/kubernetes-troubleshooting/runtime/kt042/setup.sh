#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-geo.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: geo-deploy
  namespace: prod
  labels:
    app: geo
spec:
  replicas: 2
  selector:
    matchLabels:
      app: geo
  template:
    metadata:
      labels:
        app: geo
    spec:
      containers:
        - name: geo
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
