#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-ha.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: ha-deploy
  namespace: prod
  labels:
    app: ha
spec:
  replicas: 2
  selector:
    matchLabels:
      app: ha
  template:
    metadata:
      labels:
        app: ha
    spec:
      containers:
        - name: ha
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
