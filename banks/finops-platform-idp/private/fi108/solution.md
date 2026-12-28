```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/gw.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: gw-db
spec:
  storageGB: 50
EOF
```
