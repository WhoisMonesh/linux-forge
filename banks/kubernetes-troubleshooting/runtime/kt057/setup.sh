#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-kiosk.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: kiosk-deploy
  namespace: prod
  labels:
    app: kiosk
spec:
  replicas: 2
  selector:
    matchLabels:
      app: kiosk
  template:
    metadata:
      labels:
        app: kiosk
    spec:
      containers:
        - name: kiosk
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
