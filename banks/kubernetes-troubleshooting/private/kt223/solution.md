```bash
sed -i 's|wrong-label|fin|g' /opt/k8s-fix/svc-fin.yaml
cat /opt/k8s-fix/svc-fin.yaml
```

**Why:** Replacing `wrong-label` with `fin` restores valid configuration (`app: fin`) without duplicating keys or corrupting the file.
