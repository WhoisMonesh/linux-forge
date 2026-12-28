```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-kiosk.yaml
sed -i 's|wrong-label|kiosk|g' /opt/k8s-fix/svc-kiosk.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `kiosk` restores valid configuration (`app: kiosk`) without duplicating keys or corrupting the file.
