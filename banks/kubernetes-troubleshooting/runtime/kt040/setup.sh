#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-form.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: form-deploy
  namespace: prod
  labels:
    app: form
spec:
  replicas: 2
  selector:
    matchLabels:
      app: form
  template:
    metadata:
      labels:
        app: form
    spec:
      containers:
        - name: form
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
