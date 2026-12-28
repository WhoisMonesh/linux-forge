```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/ha.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: ha-db
spec:
  storageGB: 50
EOF
```
