```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-fw.yaml
sed -i 's|wrong-label|fw|g' /opt/k8s-fix/svc-fw.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `fw` restores valid configuration (`app: fw`) without duplicating keys or corrupting the file.
