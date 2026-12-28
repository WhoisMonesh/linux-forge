```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/geo.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: geo-db
spec:
  storageGB: 50
EOF
```
