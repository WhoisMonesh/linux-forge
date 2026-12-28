```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/secret-db-creds.yaml
apiVersion: v1
kind: Secret
metadata:
  name: db-creds
  namespace: prod
EOF
```
