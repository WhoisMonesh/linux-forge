#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-acct.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: acct-deploy
  namespace: prod
  labels:
    app: acct
spec:
  replicas: 2
  selector:
    matchLabels:
      app: acct
  template:
    metadata:
      labels:
        app: acct
    spec:
      containers:
        - name: acct
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
