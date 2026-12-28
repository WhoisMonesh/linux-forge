```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cert.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: cert-strict
spec:
  mtls:
    mode: STRICT
EOF
```
