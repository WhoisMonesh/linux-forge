```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-cache.yaml
sed -i 's|wrong-label|cache|g' /opt/k8s-fix/svc-cache.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `cache` restores valid configuration (`app: cache`) without duplicating keys or corrupting the file.
