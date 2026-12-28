```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/mail.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: mail-db
spec:
  storageGB: 50
EOF
```
