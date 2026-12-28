```bash
sed -i 's|wrong-label|core|g' /opt/k8s-fix/svc-core.yaml
cat /opt/k8s-fix/svc-core.yaml
```

**Why:** Replacing `wrong-label` with `core` restores valid configuration (`app: core`) without duplicating keys or corrupting the file.
