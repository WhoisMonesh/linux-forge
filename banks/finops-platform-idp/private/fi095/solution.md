```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/evt.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: evt-db
spec:
  storageGB: 50
EOF
```
