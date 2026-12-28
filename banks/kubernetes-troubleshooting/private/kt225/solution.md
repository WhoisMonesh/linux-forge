```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-flow.yaml
sed -i 's|wrong-label|flow|g' /opt/k8s-fix/svc-flow.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `flow` restores valid configuration (`app: flow`) without duplicating keys or corrupting the file.
