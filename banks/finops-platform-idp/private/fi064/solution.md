```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/adm.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: adm-db
spec:
  storageGB: 50
EOF
```
