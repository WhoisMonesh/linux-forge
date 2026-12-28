```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-arch.yaml
sed -i 's|wrong-label|arch|g' /opt/k8s-fix/svc-arch.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `arch` restores valid configuration (`app: arch`) without duplicating keys or corrupting the file.
