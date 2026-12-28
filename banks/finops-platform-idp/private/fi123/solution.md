```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/mesh.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: mesh-db
spec:
  storageGB: 50
EOF
```
