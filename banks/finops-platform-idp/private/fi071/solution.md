```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/bak.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: bak-db
spec:
  storageGB: 50
EOF
```
