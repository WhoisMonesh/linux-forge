```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-data.yaml
sed -i 's|wrong-label|data|g' /opt/k8s-fix/svc-data.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `data` restores valid configuration (`app: data`) without duplicating keys or corrupting the file.
