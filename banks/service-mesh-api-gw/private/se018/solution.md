```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-cdn.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: cdn
spec:
  hosts: [cdn.svc.cluster.local]
EOF
```
