```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/app.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: app-db
spec:
  storageGB: 50
EOF
```
