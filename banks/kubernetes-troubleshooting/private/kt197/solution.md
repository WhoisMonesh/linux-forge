```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-bill.yaml
sed -i 's|wrong-label|bill|g' /opt/k8s-fix/svc-bill.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `bill` restores valid configuration (`app: bill`) without duplicating keys or corrupting the file.
