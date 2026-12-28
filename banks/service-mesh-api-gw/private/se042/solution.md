```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-geo.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: geo
spec:
  hosts: [geo.svc.cluster.local]
EOF
```
