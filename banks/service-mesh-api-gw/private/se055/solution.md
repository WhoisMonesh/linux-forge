```bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-job.yaml
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: job
spec:
  hosts: [job.svc.cluster.local]
EOF
```
