```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/service-catalog-svc.yaml
apiVersion: v1
kind: Service
metadata:
  name: catalog-svc
  namespace: prod
EOF
```
