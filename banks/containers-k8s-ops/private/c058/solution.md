```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/service-orders-svc.yaml
apiVersion: v1
kind: Service
metadata:
  name: orders-svc
  namespace: prod
EOF
```
