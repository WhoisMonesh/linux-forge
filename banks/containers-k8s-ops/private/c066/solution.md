```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/statefulset-postgres-ss.yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: postgres-ss
  namespace: prod
EOF
```
