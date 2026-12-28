```bash
sed -i 's|broken_cmd|sh|g' /opt/k8s-fix/crash-kiosk.yaml
cat /opt/k8s-fix/crash-kiosk.yaml
```

**Why:** Replacing `broken_cmd` with `sh` restores valid configuration (`command: ["/bin/sh"]`) without duplicating keys or corrupting the file.
