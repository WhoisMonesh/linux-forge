```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/db.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: db-db
spec:
  storageGB: 50
EOF
```
