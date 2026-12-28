```bash
sed -i 's|wrong-label|flag|g' /opt/k8s-fix/svc-flag.yaml
cat /opt/k8s-fix/svc-flag.yaml
```

**Why:** Replacing `wrong-label` with `flag` restores valid configuration (`app: flag`) without duplicating keys or corrupting the file.
