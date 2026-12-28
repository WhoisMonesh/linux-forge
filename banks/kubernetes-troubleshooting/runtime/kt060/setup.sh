#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-map.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: map-deploy
  namespace: prod
  labels:
    app: map
spec:
  replicas: 2
  selector:
    matchLabels:
      app: map
  template:
    metadata:
      labels:
        app: map
    spec:
      containers:
        - name: map
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
