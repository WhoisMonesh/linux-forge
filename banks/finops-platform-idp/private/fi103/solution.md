```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/fw.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: fw-db
spec:
  storageGB: 50
EOF
```
