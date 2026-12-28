```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cart.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: cart-strict
spec:
  mtls:
    mode: STRICT
EOF
```
