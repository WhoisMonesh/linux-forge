```bash
sed -i 's|wrong-label|key|g' /opt/k8s-fix/svc-key.yaml
cat /opt/k8s-fix/svc-key.yaml
```

**Why:** Replacing `wrong-label` with `key` restores valid configuration (`app: key`) without duplicating keys or corrupting the file.
