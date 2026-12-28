```bash
sed -i 's|wrong-label|auth|g' /opt/k8s-fix/svc-auth.yaml
cat /opt/k8s-fix/svc-auth.yaml
```

**Why:** Replacing `wrong-label` with `auth` restores valid configuration (`app: auth`) without duplicating keys or corrupting the file.
