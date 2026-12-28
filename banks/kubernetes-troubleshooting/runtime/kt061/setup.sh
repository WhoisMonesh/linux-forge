#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-mesh.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: mesh-deploy
  namespace: prod
  labels:
    app: mesh
spec:
  replicas: 2
  selector:
    matchLabels:
      app: mesh
  template:
    metadata:
      labels:
        app: mesh
    spec:
      containers:
        - name: mesh
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
