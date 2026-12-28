```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/alert.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: alert-db
spec:
  storageGB: 50
EOF
```
