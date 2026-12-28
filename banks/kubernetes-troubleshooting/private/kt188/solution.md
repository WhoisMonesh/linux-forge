```bash
sed -i 's|wrong-label|adm|g' /opt/k8s-fix/svc-adm.yaml
cat /opt/k8s-fix/svc-adm.yaml
```

**Why:** Replacing `wrong-label` with `adm` restores valid configuration (`app: adm`) without duplicating keys or corrupting the file.
