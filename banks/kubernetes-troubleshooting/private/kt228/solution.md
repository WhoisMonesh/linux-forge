```bash
sed -i 's|wrong-label|geo|g' /opt/k8s-fix/svc-geo.yaml
cat /opt/k8s-fix/svc-geo.yaml
```

**Why:** Replacing `wrong-label` with `geo` restores valid configuration (`app: geo`) without duplicating keys or corrupting the file.
