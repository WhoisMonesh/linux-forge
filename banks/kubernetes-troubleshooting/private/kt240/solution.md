```bash
sed -i 's|wrong-label|inv|g' /opt/k8s-fix/svc-inv.yaml
cat /opt/k8s-fix/svc-inv.yaml
```

**Why:** Replacing `wrong-label` with `inv` restores valid configuration (`app: inv`) without duplicating keys or corrupting the file.
