```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-app.yaml
sed -i 's|wrong-label|app|g' /opt/k8s-fix/svc-app.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `app` restores valid configuration (`app: app`) without duplicating keys or corrupting the file.
