```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/deployment-search.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: search
  namespace: prod
EOF
```
