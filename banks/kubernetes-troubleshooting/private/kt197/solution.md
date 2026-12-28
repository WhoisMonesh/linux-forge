```bash
sed -i 's|wrong-label|bill|g' /opt/k8s-fix/svc-bill.yaml
cat /opt/k8s-fix/svc-bill.yaml
```

**Why:** Replacing `wrong-label` with `bill` restores valid configuration (`app: bill`) without duplicating keys or corrupting the file.
