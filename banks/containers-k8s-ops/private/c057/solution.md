```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/service-payments-svc.yaml
apiVersion: v1
kind: Service
metadata:
  name: payments-svc
  namespace: prod
EOF
```
