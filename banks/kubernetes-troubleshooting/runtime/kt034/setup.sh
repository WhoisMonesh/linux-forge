#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-exp.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: exp-deploy
  namespace: prod
  labels:
    app: exp
spec:
  replicas: 2
  selector:
    matchLabels:
      app: exp
  template:
    metadata:
      labels:
        app: exp
    spec:
      containers:
        - name: exp
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
