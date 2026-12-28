```bash
sed -i 's|privileged: true|privileged: false|g' /opt/k8s-fix/sec-cache.yaml
cat /opt/k8s-fix/sec-cache.yaml
```

**Why:** Replacing `privileged: true` with `privileged: false` restores valid configuration (`privileged: false`) without duplicating keys or corrupting the file.
