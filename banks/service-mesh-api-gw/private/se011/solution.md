```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-bill.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: bill
spec:
  hosts: [bill.svc.cluster.local]
EOF
```
