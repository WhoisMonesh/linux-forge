```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/deployment-gateway.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gateway
  namespace: prod
EOF
```
