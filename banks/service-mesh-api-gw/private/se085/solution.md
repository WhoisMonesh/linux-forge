```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cms.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: cms-strict
spec:
  mtls:
    mode: STRICT
EOF
```
