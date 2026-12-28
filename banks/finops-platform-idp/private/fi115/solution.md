```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/ing.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: ing-db
spec:
  storageGB: 50
EOF
```
