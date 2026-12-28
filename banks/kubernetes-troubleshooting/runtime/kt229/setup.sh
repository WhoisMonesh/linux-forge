#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/svc-git.yaml
apiVersion: v1
kind: Service
metadata:
  name: git-svc
  namespace: prod
spec:
  type: ClusterIP
  selector:
    app: wrong-label
  ports:
    - name: http
      port: 80
      targetPort: 8080
EOF
