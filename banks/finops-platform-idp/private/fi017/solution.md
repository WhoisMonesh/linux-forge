```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cart.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cart
spec:
  type: service
  owner: team-cart
EOF
```
