```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/deployment-catalog.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalog
  namespace: prod
EOF
```
