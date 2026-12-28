```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-meta.yaml
sed -i 's|wrong-label|meta|g' /opt/k8s-fix/svc-meta.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `meta` restores valid configuration (`app: meta`) without duplicating keys or corrupting the file.
