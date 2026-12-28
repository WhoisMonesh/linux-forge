```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-crm.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: crm
spec:
  hosts: [crm.svc.cluster.local]
EOF
```
