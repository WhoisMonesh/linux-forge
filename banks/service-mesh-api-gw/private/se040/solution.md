```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-form.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: form
spec:
  hosts: [form.svc.cluster.local]
EOF
```
