```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/bus.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: bus-db
spec:
  storageGB: 50
EOF
```
