```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-api.yaml
sed -i 's|wrong-label|api|g' /opt/k8s-fix/svc-api.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `api` restores valid configuration (`app: api`) without duplicating keys or corrupting the file.
