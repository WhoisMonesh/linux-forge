```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-dns.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: dns-strict
spec:
  mtls:
    mode: STRICT
EOF
```
