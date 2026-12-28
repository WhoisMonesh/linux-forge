#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-gql.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gql-deploy
  namespace: prod
  labels:
    app: gql
spec:
  replicas: 2
  selector:
    matchLabels:
      app: gql
  template:
    metadata:
      labels:
        app: gql
    spec:
      containers:
        - name: gql
          image: busybox:1.37
          command: ["/bin/broken_cmd"]
          args: ["-c", "sleep 3600"]
EOF
