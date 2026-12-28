```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-adm.yaml
sed -i 's|wrong-label|adm|g' /opt/k8s-fix/svc-adm.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `adm` restores valid configuration (`app: adm`) without duplicating keys or corrupting the file.
