```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/blob.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: blob-db
spec:
  storageGB: 50
EOF
```
