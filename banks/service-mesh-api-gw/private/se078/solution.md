```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-calc.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: calc-strict
spec:
  mtls:
    mode: STRICT
EOF
```
