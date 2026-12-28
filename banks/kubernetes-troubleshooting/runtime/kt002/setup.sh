#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-adm.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: adm-deploy
  namespace: prod
  labels:
    app: adm
spec:
  replicas: 2
  selector:
    matchLabels:
      app: adm
  template:
    metadata:
      labels:
        app: adm
    spec:
      containers:
        - name: adm
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
