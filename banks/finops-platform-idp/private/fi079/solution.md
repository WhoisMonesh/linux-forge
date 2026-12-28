```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/cart.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: cart-db
spec:
  storageGB: 50
EOF
```
