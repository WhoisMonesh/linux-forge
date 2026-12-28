```bash
sed -i 's|wrong-label|idx|g' /opt/k8s-fix/svc-idx.yaml
cat /opt/k8s-fix/svc-idx.yaml
```

**Why:** Replacing `wrong-label` with `idx` restores valid configuration (`app: idx`) without duplicating keys or corrupting the file.
