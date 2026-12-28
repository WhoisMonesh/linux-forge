```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-etl.yaml
sed -i 's|wrong-label|etl|g' /opt/k8s-fix/svc-etl.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `etl` restores valid configuration (`app: etl`) without duplicating keys or corrupting the file.
