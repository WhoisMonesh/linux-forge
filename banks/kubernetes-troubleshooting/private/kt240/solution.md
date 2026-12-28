```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-inv.yaml
sed -i 's|wrong-label|inv|g' /opt/k8s-fix/svc-inv.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `inv` restores valid configuration (`app: inv`) without duplicating keys or corrupting the file.
