```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-map.yaml
sed -i 's|wrong-label|map|g' /opt/k8s-fix/svc-map.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `map` restores valid configuration (`app: map`) without duplicating keys or corrupting the file.
