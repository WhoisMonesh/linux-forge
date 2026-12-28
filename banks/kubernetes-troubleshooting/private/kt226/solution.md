```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-form.yaml
sed -i 's|wrong-label|form|g' /opt/k8s-fix/svc-form.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `form` restores valid configuration (`app: form`) without duplicating keys or corrupting the file.
