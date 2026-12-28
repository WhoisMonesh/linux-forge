```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/boot.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: boot-db
spec:
  storageGB: 50
EOF
```
