```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-db.yaml
sed -i 's|wrong-label|db|g' /opt/k8s-fix/svc-db.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `db` restores valid configuration (`app: db`) without duplicating keys or corrupting the file.
