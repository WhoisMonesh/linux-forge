```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-idx.yaml
sed -i 's|wrong-label|idx|g' /opt/k8s-fix/svc-idx.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `idx` restores valid configuration (`app: idx`) without duplicating keys or corrupting the file.
