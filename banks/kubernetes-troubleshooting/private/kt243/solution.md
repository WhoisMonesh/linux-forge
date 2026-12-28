```bash
sed -i 's|wrong-label|kiosk|g' /opt/k8s-fix/svc-kiosk.yaml
cat /opt/k8s-fix/svc-kiosk.yaml
```

**Why:** Replacing `wrong-label` with `kiosk` restores valid configuration (`app: kiosk`) without duplicating keys or corrupting the file.
