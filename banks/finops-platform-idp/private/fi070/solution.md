```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/auto.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: auto-db
spec:
  storageGB: 50
EOF
```
