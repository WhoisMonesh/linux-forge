#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-cert.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: cert-deploy
  namespace: prod
  labels:
    app: cert
spec:
  replicas: 2
  selector:
    matchLabels:
      app: cert
  template:
    metadata:
      labels:
        app: cert
    spec:
      containers:
        - name: cert
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
