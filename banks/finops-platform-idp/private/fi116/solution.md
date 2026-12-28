```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/inv.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: inv-db
spec:
  storageGB: 50
EOF
```
