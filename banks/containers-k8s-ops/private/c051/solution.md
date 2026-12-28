```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/deployment-payments.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: payments
  namespace: prod
EOF
```
