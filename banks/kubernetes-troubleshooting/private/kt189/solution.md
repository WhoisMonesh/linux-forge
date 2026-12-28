```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-alert.yaml
sed -i 's|wrong-label|alert|g' /opt/k8s-fix/svc-alert.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `alert` restores valid configuration (`app: alert`) without duplicating keys or corrupting the file.
