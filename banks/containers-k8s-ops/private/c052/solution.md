```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/deployment-orders.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: orders
  namespace: prod
EOF
```
