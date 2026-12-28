```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/dns.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: dns-db
spec:
  storageGB: 50
EOF
```
