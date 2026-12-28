```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/core.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: core-db
spec:
  storageGB: 50
EOF
```
