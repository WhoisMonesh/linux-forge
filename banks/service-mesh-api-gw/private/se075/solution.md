```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-boot.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: boot-strict
spec:
  mtls:
    mode: STRICT
EOF
```
