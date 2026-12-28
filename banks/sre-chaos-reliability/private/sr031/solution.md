```bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/edge.yaml
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  name: kill-edge
spec:
  action: pod-kill
  mode: one
EOF
```
