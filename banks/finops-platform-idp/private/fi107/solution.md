```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/grpc.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: grpc-db
spec:
  storageGB: 50
EOF
```
