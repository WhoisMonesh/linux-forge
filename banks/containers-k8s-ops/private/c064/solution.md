```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/secret-api-keys.yaml
apiVersion: v1
kind: Secret
metadata:
  name: api-keys
  namespace: prod
EOF
```
