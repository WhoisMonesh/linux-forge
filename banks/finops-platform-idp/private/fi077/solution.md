```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/cache.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: cache-db
spec:
  storageGB: 50
EOF
```
