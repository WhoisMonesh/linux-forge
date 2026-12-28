```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-edge.yaml
sed -i 's|wrong-label|edge|g' /opt/k8s-fix/svc-edge.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `edge` restores valid configuration (`app: edge`) without duplicating keys or corrupting the file.
