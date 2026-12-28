```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/log.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: log-db
spec:
  storageGB: 50
EOF
```
