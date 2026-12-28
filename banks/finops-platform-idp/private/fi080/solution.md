```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/cdn.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: cdn-db
spec:
  storageGB: 50
EOF
```
