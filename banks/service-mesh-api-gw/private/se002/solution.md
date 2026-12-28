```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-adm.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: adm
spec:
  hosts: [adm.svc.cluster.local]
EOF
```
