```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-calc.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: calc
spec:
  hosts: [calc.svc.cluster.local]
EOF
```
