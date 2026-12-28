```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-ha.yaml
sed -i 's|wrong-label|ha|g' /opt/k8s-fix/svc-ha.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `ha` restores valid configuration (`app: ha`) without duplicating keys or corrupting the file.
