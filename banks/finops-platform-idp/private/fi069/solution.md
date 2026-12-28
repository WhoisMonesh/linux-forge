```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/auth.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: auth-db
spec:
  storageGB: 50
EOF
```
