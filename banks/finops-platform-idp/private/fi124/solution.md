```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/meta.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: meta-db
spec:
  storageGB: 50
EOF
```
