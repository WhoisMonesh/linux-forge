#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-mail.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: mail-deploy
  namespace: prod
  labels:
    app: mail
spec:
  replicas: 2
  selector:
    matchLabels:
      app: mail
  template:
    metadata:
      labels:
        app: mail
    spec:
      containers:
        - name: mail
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
