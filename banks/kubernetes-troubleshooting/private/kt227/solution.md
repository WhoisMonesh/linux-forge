```bash
sed -i 's|wrong-label|fw|g' /opt/k8s-fix/svc-fw.yaml
cat /opt/k8s-fix/svc-fw.yaml
```

**Why:** Replacing `wrong-label` with `fw` restores valid configuration (`app: fw`) without duplicating keys or corrupting the file.
