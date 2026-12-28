```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-ing.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: ing
spec:
  hosts: [ing.svc.cluster.local]
EOF
```
