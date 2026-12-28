```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-hr.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: hr-strict
spec:
  mtls:
    mode: STRICT
EOF
```
