```bash
sed -i 's|wrong-label|map|g' /opt/k8s-fix/svc-map.yaml
cat /opt/k8s-fix/svc-map.yaml
```

**Why:** Replacing `wrong-label` with `map` restores valid configuration (`app: map`) without duplicating keys or corrupting the file.
