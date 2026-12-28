```bash
sed -i 's|does-not-exist|1.27-alpine|g' /opt/k8s-fix/img-api.yaml
cat /opt/k8s-fix/img-api.yaml
```

**Why:** Replacing `does-not-exist` with `1.27-alpine` restores valid configuration (`image: nginx:1.27-alpine`) without duplicating keys or corrupting the file.
