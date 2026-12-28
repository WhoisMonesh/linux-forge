```bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-iam.yaml
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  name: iam-strict
spec:
  mtls:
    mode: STRICT
EOF
```
