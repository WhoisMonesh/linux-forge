```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/arch.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: arch-db
spec:
  storageGB: 50
EOF
```
