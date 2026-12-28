```bash
mkdir -p /opt/chaos/pod
cat <<'EOF' > /opt/chaos/pod/ha.yaml
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  name: kill-ha
spec:
  action: pod-kill
  mode: one
EOF
```
