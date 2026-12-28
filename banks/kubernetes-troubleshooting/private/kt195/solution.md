```bash
sed -i 's|wrong-label|bak|g' /opt/k8s-fix/svc-bak.yaml
cat /opt/k8s-fix/svc-bak.yaml
```

**Why:** Replacing `wrong-label` with `bak` restores valid configuration (`app: bak`) without duplicating keys or corrupting the file.
