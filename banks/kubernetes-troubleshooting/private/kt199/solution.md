```bash
sed -i 's|wrong-label|boot|g' /opt/k8s-fix/svc-boot.yaml
cat /opt/k8s-fix/svc-boot.yaml
```

**Why:** Replacing `wrong-label` with `boot` restores valid configuration (`app: boot`) without duplicating keys or corrupting the file.
