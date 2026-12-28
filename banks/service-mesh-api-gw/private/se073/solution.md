```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-bill.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: bill-strict
spec:
  mtls:
    mode: STRICT
EOF
```
