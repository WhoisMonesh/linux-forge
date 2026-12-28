```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-hr.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: hr
spec:
  hosts: [hr.svc.cluster.local]
EOF
```
