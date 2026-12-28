```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-auth.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: auth
spec:
  hosts: [auth.svc.cluster.local]
EOF
```
