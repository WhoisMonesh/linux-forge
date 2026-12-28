```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/docs.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: docs-db
spec:
  storageGB: 50
EOF
```
