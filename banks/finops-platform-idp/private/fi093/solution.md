```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/edge.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: edge-db
spec:
  storageGB: 50
EOF
```
