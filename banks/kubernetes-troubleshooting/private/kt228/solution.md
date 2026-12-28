```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-geo.yaml
sed -i 's|wrong-label|geo|g' /opt/k8s-fix/svc-geo.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `geo` restores valid configuration (`app: geo`) without duplicating keys or corrupting the file.
