```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/api.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: api-db
spec:
  storageGB: 50
EOF
```
