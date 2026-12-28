```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/kiosk.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: kiosk-db
spec:
  storageGB: 50
EOF
```
