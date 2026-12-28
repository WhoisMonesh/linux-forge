```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/key.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: key-db
spec:
  storageGB: 50
EOF
```
