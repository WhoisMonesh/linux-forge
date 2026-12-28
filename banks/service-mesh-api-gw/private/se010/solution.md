```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-batch.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: batch
spec:
  hosts: [batch.svc.cluster.local]
EOF
```
