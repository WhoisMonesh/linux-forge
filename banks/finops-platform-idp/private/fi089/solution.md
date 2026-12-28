```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/data.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: data-db
spec:
  storageGB: 50
EOF
```
