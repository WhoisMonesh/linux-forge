```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/file.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: file-db
spec:
  storageGB: 50
EOF
```
