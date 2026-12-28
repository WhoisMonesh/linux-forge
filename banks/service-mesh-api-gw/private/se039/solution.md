```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-flow.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: flow
spec:
  hosts: [flow.svc.cluster.local]
EOF
```
