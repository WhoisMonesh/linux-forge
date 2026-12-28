```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-inv.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: inv
spec:
  hosts: [inv.svc.cluster.local]
EOF
```
