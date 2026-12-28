```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-cli.yaml
sed -i 's|wrong-label|cli|g' /opt/k8s-fix/svc-cli.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `cli` restores valid configuration (`app: cli`) without duplicating keys or corrupting the file.
