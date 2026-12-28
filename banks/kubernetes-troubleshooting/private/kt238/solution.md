```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-img.yaml
sed -i 's|wrong-label|img|g' /opt/k8s-fix/svc-img.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `img` restores valid configuration (`app: img`) without duplicating keys or corrupting the file.
