#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-fed.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: fed-deploy
  namespace: prod
  labels:
    app: fed
spec:
  replicas: 2
  selector:
    matchLabels:
      app: fed
  template:
    metadata:
      labels:
        app: fed
    spec:
      containers:
        - name: fed
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
