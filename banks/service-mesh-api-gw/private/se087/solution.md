```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-crm.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: crm-strict
spec:
  mtls:
    mode: STRICT
EOF
```
