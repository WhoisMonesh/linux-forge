```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/batch.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: batch-db
spec:
  storageGB: 50
EOF
```
