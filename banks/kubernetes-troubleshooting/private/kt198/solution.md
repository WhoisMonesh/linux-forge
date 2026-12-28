```bash
sed -i 's|wrong-label|blob|g' /opt/k8s-fix/svc-blob.yaml
cat /opt/k8s-fix/svc-blob.yaml
```

**Why:** Replacing `wrong-label` with `blob` restores valid configuration (`app: blob`) without duplicating keys or corrupting the file.
