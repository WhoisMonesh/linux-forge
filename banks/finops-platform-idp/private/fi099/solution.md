```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/fin.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: fin-db
spec:
  storageGB: 50
EOF
```
