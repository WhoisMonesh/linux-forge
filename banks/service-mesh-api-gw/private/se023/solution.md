```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-cms.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: cms
spec:
  hosts: [cms.svc.cluster.local]
EOF
```
