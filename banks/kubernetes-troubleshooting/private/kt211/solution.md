```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-crm.yaml
sed -i 's|wrong-label|crm|g' /opt/k8s-fix/svc-crm.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `crm` restores valid configuration (`app: crm`) without duplicating keys or corrupting the file.
