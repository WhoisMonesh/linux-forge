```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/statefulset-redis-ss.yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: redis-ss
  namespace: prod
EOF
```
