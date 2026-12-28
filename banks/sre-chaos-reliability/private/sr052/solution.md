```bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/img.yaml
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  name: kill-img
spec:
  action: pod-kill
  mode: one
EOF
```
