```bash
sed -i 's|broken_cmd|sh|g' /opt/k8s-fix/crash-form.yaml
cat /opt/k8s-fix/crash-form.yaml
```

**Why:** Replacing `broken_cmd` with `sh` restores valid configuration (`command: ["/bin/sh"]`) without duplicating keys or corrupting the file.
