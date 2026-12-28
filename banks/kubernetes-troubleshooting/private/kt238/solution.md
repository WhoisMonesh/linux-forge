```bash
sed -i 's|wrong-label|img|g' /opt/k8s-fix/svc-img.yaml
cat /opt/k8s-fix/svc-img.yaml
```

**Why:** Replacing `wrong-label` with `img` restores valid configuration (`app: img`) without duplicating keys or corrupting the file.
