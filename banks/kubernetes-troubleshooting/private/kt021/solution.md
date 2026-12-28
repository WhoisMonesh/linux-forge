```bash
sed -i 's|broken_cmd|sh|g' /opt/k8s-fix/crash-ci.yaml
cat /opt/k8s-fix/crash-ci.yaml
```

**Why:** Replacing `broken_cmd` with `sh` restores valid configuration (`command: ["/bin/sh"]`) without duplicating keys or corrupting the file.
