```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/deployment-auth.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: auth
  namespace: prod
EOF
```
