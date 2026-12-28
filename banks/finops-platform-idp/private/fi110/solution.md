```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/hook.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: hook-db
spec:
  storageGB: 50
EOF
```
