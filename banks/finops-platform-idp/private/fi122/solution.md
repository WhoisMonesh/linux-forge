```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/map.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: map-db
spec:
  storageGB: 50
EOF
```
