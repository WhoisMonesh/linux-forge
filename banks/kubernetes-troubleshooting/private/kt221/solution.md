```bash
sed -i 's|wrong-label|fed|g' /opt/k8s-fix/svc-fed.yaml
cat /opt/k8s-fix/svc-fed.yaml
```

**Why:** Replacing `wrong-label` with `fed` restores valid configuration (`app: fed`) without duplicating keys or corrupting the file.
