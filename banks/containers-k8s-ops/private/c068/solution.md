```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/statefulset-kafka-ss.yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: kafka-ss
  namespace: prod
EOF
```
