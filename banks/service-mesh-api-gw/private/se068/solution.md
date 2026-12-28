```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-arch.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: arch-strict
spec:
  mtls:
    mode: STRICT
EOF
```
