```bash
grep -n 'does-not-exist' /opt/k8s-fix/img-kiosk.yaml
sed -i 's|does-not-exist|1.27-alpine|g' /opt/k8s-fix/img-kiosk.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `does-not-exist` with `1.27-alpine` restores valid configuration (`image: nginx:1.27-alpine`) without duplicating keys or corrupting the file.
