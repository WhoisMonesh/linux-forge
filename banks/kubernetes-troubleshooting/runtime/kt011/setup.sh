#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-bill.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: bill-deploy
  namespace: prod
  labels:
    app: bill
spec:
  replicas: 2
  selector:
    matchLabels:
      app: bill
  template:
    metadata:
      labels:
        app: bill
    spec:
      containers:
        - name: bill
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
