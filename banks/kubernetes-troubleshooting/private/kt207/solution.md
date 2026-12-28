```bash
sed -i 's|wrong-label|ci|g' /opt/k8s-fix/svc-ci.yaml
cat /opt/k8s-fix/svc-ci.yaml
```

**Why:** Replacing `wrong-label` with `ci` restores valid configuration (`app: ci`) without duplicating keys or corrupting the file.
