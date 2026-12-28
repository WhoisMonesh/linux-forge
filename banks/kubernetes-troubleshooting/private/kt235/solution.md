```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-hr.yaml
sed -i 's|wrong-label|hr|g' /opt/k8s-fix/svc-hr.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `hr` restores valid configuration (`app: hr`) without duplicating keys or corrupting the file.
