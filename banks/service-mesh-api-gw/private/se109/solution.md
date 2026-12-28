```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-ha.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: ha-strict
spec:
  mtls:
    mode: STRICT
EOF
```
