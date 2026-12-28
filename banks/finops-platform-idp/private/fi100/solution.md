```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/flag.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: flag-db
spec:
  storageGB: 50
EOF
```
