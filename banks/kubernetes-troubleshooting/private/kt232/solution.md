```bash
sed -i 's|wrong-label|gw|g' /opt/k8s-fix/svc-gw.yaml
cat /opt/k8s-fix/svc-gw.yaml
```

**Why:** Replacing `wrong-label` with `gw` restores valid configuration (`app: gw`) without duplicating keys or corrupting the file.
