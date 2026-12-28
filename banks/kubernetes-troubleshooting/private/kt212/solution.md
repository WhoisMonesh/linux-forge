```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-cron.yaml
sed -i 's|wrong-label|cron|g' /opt/k8s-fix/svc-cron.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `cron` restores valid configuration (`app: cron`) without duplicating keys or corrupting the file.
