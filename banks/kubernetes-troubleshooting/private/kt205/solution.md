```bash
sed -i 's|wrong-label|cert|g' /opt/k8s-fix/svc-cert.yaml
cat /opt/k8s-fix/svc-cert.yaml
```

**Why:** Replacing `wrong-label` with `cert` restores valid configuration (`app: cert`) without duplicating keys or corrupting the file.
