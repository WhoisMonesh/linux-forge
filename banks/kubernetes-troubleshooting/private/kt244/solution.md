```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-log.yaml
sed -i 's|wrong-label|log|g' /opt/k8s-fix/svc-log.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `log` restores valid configuration (`app: log`) without duplicating keys or corrupting the file.
