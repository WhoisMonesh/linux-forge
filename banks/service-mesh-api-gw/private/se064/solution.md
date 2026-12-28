```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-adm.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: adm-strict
spec:
  mtls:
    mode: STRICT
EOF
```
