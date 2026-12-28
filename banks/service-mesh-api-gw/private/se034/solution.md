```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-exp.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: exp
spec:
  hosts: [exp.svc.cluster.local]
EOF
```
