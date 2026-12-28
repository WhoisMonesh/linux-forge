```bash
sed -i 's|16Mi|512Mi|g' /opt/k8s-fix/oom-inv.yaml
cat /opt/k8s-fix/oom-inv.yaml
```

**Why:** Replacing `16Mi` with `512Mi` restores valid configuration (`memory: "512Mi"`) without duplicating keys or corrupting the file.
