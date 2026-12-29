#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/api-deploy.yaml
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
apiVersion: apps/v1
kind: Deployment
metadata:
  name: api-prod
  namespace: prod
spec:
  replicas: 2
  template:
    spec:
      containers:
        - name: api
          command: ["/bin/broken_cmd"]
EOF
cat <<'EOF' > /opt/k8s-fix/api-svc.yaml
apiVersion: v1
kind: Service
metadata:
  name: api-svc
  namespace: prod
spec:
  selector:
    app: wrong-label
  ports:
    - port: 80
EOF
cat <<'EOF' > /opt/k8s-fix/security.yaml
apiVersion: v1
kind: Pod
metadata:
  name: worker-pod
  namespace: prod
spec:
  containers:
    - name: worker
      securityContext:
        privileged: true
EOF
