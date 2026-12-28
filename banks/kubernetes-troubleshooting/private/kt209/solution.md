```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-cms.yaml
sed -i 's|wrong-label|cms|g' /opt/k8s-fix/svc-cms.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `cms` restores valid configuration (`app: cms`) without duplicating keys or corrupting the file.
