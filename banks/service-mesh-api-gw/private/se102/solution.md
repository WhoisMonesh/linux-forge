```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-form.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: form-strict
spec:
  mtls:
    mode: STRICT
EOF
```
